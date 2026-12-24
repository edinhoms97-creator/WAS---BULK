#!/usr/bin/env python3
"""
repack_apk.py — Reempacota, alinha e assina um APK corretamente.

Corrige tres defeitos que faziam o Android recusar a instalacao
("O app nao foi instalado"):

  1. resources.arsc comprimido (DEFLATED) -> o Android 11+ exige
     STORED (sem compressao) e alinhado em fronteira de 4 bytes quando
     targetSdkVersion >= 30. Nosso app tem targetSdk 34.
  2. Ausencia de APK Signature Scheme v2 (so havia v1/jarsigner).
  3. META-INF/services/* apagado, o que quebra ServiceLoader em runtime.

Alem disso faz zipalign de verdade em todas as entradas nao comprimidas.

A assinatura v2 e implementada aqui conforme a especificacao oficial
(https://source.android.com/docs/security/features/apksigning/v2).
"""

import base64
import hashlib
import os
import struct
import subprocess
import sys
import tempfile
import zlib

# ---------------------------------------------------------------- constantes

SIG_BLOCK_MAGIC = b"APK Sig Block 42"
V2_BLOCK_ID = 0x7109871A
ALGO_RSA_PKCS1_V15_SHA256 = 0x0103  # confirmado no APK original e no androguard
CHUNK = 1024 * 1024

SIGNER_NAME = "WASBULKM"

# entradas de assinatura JAR que nunca devem ser copiadas de um APK de origem
def is_signature_entry(name: str) -> bool:
    if not name.startswith("META-INF/"):
        return False
    rest = name[len("META-INF/"):]
    if "/" in rest:  # subpastas (META-INF/services/..., META-INF/com/...)
        return False
    up = rest.upper()
    return (
        up == "MANIFEST.MF"
        or up.endswith(".SF")
        or up.endswith(".RSA")
        or up.endswith(".DSA")
        or up.endswith(".EC")
        or up.startswith("SIG-")
    )


def u16(v): return struct.pack("<H", v)
def u32(v): return struct.pack("<I", v)
def u64(v): return struct.pack("<Q", v)


# ------------------------------------------------------- leitura de zip fonte

class Entry:
    __slots__ = ("name", "data", "method", "crc", "usize")

    def __init__(self, name, data, method, crc):
        self.name = name
        self.data = data
        self.method = method
        self.crc = crc
        self.usize = len(data)


def read_zip(path):
    """Le um zip preservando o metodo de compressao de cada entrada."""
    raw = open(path, "rb").read()
    i = raw.rfind(b"PK\x05\x06")
    assert i != -1, f"EOCD nao encontrado em {path}"
    (_, _, _, ntot, cdsize, cdoff, clen) = struct.unpack("<HHHHIIH", raw[i + 4:i + 22])
    entries = []
    p = cdoff
    for _ in range(ntot):
        assert raw[p:p + 4] == b"PK\x01\x02", "CD invalido"
        (vmade, vneed, flags, method, mtime, mdate, crc, csize, usize,
         fnlen, exlen, comlen, dsk, iattr, eattr, lofs) = struct.unpack(
            "<HHHHHHIIIHHHHHII", raw[p + 4:p + 46])
        name = raw[p + 46:p + 46 + fnlen].decode("utf-8")
        # ler do local file header para achar o inicio real dos dados
        l = lofs
        assert raw[l:l + 4] == b"PK\x03\x04", f"LFH invalido para {name}"
        (lfnlen, lexlen) = struct.unpack("<HH", raw[l + 26:l + 30])
        dstart = l + 30 + lfnlen + lexlen
        comp = raw[dstart:dstart + csize]
        data = zlib.decompress(comp, -15) if method == 8 else comp
        entries.append(Entry(name, data, method, crc))
        p += 46 + fnlen + exlen + comlen
    return entries


# --------------------------------------------------- escrita de zip alinhado

def _extra_for_padding(pad_len):
    """Campo extra bem formado (e ignorado) para conseguir o alinhamento."""
    if pad_len == 0:
        return b""
    assert pad_len >= 4
    return struct.pack("<HH", 0xD935, pad_len - 4) + b"\x00" * (pad_len - 4)


def write_aligned_zip(entries, out_path, align=4, page_align=4096, log=None):
    """Escreve o zip garantindo que os dados de entradas STORED fiquem alinhados."""
    out = bytearray()
    central = bytearray()
    count = 0

    for e in entries:
        name_b = e.name.encode("utf-8")
        # compressao: STORED fica STORED; DEFLATED e recomprimido
        if e.method == 0:
            method = 0
            payload = e.data
        else:
            method = 8
            co = zlib.compressobj(9, zlib.DEFLATED, -15)
            payload = co.compress(e.data) + co.flush()
        crc = zlib.crc32(e.data) & 0xFFFFFFFF

        local_off = len(out)
        # alinhamento: entradas STORED precisam de dados em fronteira
        if method == 0:
            a = page_align if e.name.endswith(".so") else align
            base = local_off + 30 + len(name_b)
            need = (-base) % a
            if need != 0 and need < 4:
                need += a
            extra = _extra_for_padding(need)
        else:
            extra = b""

        out += b"PK\x03\x04"
        out += u16(20)          # version needed
        out += u16(0)           # flags
        out += u16(method)
        out += u16(0) + u16(0)  # time/date
        out += u32(crc) + u32(len(payload)) + u32(len(e.data))
        out += u16(len(name_b)) + u16(len(extra))
        out += name_b + extra
        data_off = len(out)
        if method == 0 and log:
            a = page_align if e.name.endswith(".so") else align
            assert data_off % a == 0, f"falha de alinhamento em {e.name}"
        out += payload

        # central directory
        central += b"PK\x01\x02"
        central += u16(20) + u16(20)
        central += u16(0) + u16(method)
        central += u16(0) + u16(0)
        central += u32(crc) + u32(len(payload)) + u32(len(e.data))
        central += u16(len(name_b)) + u16(0) + u16(0)
        central += u16(0) + u16(0) + u32(0)
        central += u32(local_off)
        central += name_b
        count += 1

    cd_off = len(out)
    cd_size = len(central)
    out += central

    out += b"PK\x05\x06"
    out += u16(0) + u16(0) + u16(count) + u16(count)
    out += u32(cd_size) + u32(cd_off) + u16(0)

    open(out_path, "wb").write(bytes(out))
    return cd_off, cd_size, count


# ------------------------------------------------------- assinatura v1 (JAR)

B64 = lambda b: base64.b64encode(b).decode("ascii")


def wrap72(line: bytes) -> bytes:
    """Quebra linhas do manifest em no maximo 72 bytes, com continuacao."""
    out = bytearray()
    while len(line) > 72:
        cut = 72
        # nao partir um caractere UTF-8 no meio
        while cut > 1 and (line[cut] & 0xC0) == 0x80:
            cut -= 1
        out += line[:cut] + b"\r\n "
        line = line[cut:]
    out += line + b"\r\n"
    return bytes(out)


def build_manifest(entries):
    mf = bytearray()
    mf += b"Manifest-Version: 1.0\r\n"
    mf += b"Created-By: 1.0 (WAS Bulk Mod)\r\n"
    mf += b"\r\n"
    sections = []  # (nome, bytes exatos da secao) para o .SF
    for e in entries:
        if e.name.endswith("/"):
            continue
        head = wrap72(b"Name: " + e.name.encode("utf-8"))
        dig = wrap72(b"SHA-256-Digest: " + B64(hashlib.sha256(e.data).digest()).encode())
        sec = head + dig + b"\r\n"
        sections.append((e.name, sec))
        mf += sec
    return bytes(mf), sections


def build_sf(manifest_bytes, sections):
    sf = bytearray()
    sf += b"Signature-Version: 1.0\r\n"
    sf += b"Created-By: 1.0 (WAS Bulk Mod)\r\n"
    sf += wrap72(b"SHA-256-Digest-Manifest: " + B64(hashlib.sha256(manifest_bytes).digest()).encode())
    # digest so dos main attributes (ate a primeira linha em branco)
    idx = manifest_bytes.find(b"\r\n\r\n")
    main_attrs = manifest_bytes[:idx + 2] if idx != -1 else manifest_bytes
    sf += wrap72(b"SHA-256-Digest-Manifest-Main-Attributes: "
                 + B64(hashlib.sha256(main_attrs).digest()).encode())
    sf += b"\r\n"
    for name, sec in sections:
        sf += wrap72(b"Name: " + name.encode("utf-8"))
        sf += wrap72(b"SHA-256-Digest: " + B64(hashlib.sha256(sec).digest()).encode())
        sf += b"\r\n"
    return bytes(sf)


def build_rsa(sf_bytes, cert_pem, key_pem, workdir):
    """PKCS#7 SignedData (DER) sobre o .SF, via openssl."""
    sf_path = os.path.join(workdir, SIGNER_NAME + ".SF")
    out_path = os.path.join(workdir, SIGNER_NAME + ".RSA")
    open(sf_path, "wb").write(sf_bytes)
    cmd = ["openssl", "smime", "-sign", "-binary",
           "-in", sf_path, "-signer", cert_pem, "-inkey", key_pem,
           "-outform", "DER", "-out", out_path, "-noattr", "-md", "sha256"]
    r = subprocess.run(cmd, capture_output=True)
    if r.returncode != 0:
        raise RuntimeError("openssl smime falhou: " + r.stderr.decode(errors="replace"))
    return open(out_path, "rb").read()


# ------------------------------------------------------- assinatura v2 (APK)

def chunked_digest(sections):
    n = 0
    digests = b""
    for sec in sections:
        for off in range(0, len(sec), CHUNK):
            b = sec[off:off + CHUNK]
            digests += hashlib.sha256(b"\xa5" + u32(len(b)) + b).digest()
            n += 1
    return hashlib.sha256(b"\x5a" + u32(n) + digests).digest()


def lp(b):
    """length-prefixed (uint32 LE + bytes)"""
    return u32(len(b)) + b


def rsa_sign_pkcs1v15_sha256(data, key_pem, workdir):
    df = os.path.join(workdir, "sig_input.bin")
    sf = os.path.join(workdir, "sig_output.bin")
    open(df, "wb").write(data)
    r = subprocess.run(["openssl", "dgst", "-sha256", "-sign", key_pem,
                        "-out", sf, df], capture_output=True)
    if r.returncode != 0:
        raise RuntimeError("openssl dgst falhou: " + r.stderr.decode(errors="replace"))
    return open(sf, "rb").read()


def build_v2_block(apk_bytes, cd_off, cd_size, cert_der, pubkey_der, key_pem, workdir, pad=0):
    # O APK Signing Block deve ficar alinhado (o original usa fronteira de 4096).
    # O padding entra ANTES do bloco e, portanto, faz parte da "parte 1" do
    # content digest (que vai do byte 0 ate o inicio do bloco) — por isso o
    # digest e calculado ja considerando o padding.
    i = apk_bytes.rfind(b"PK\x05\x06")
    (_, _, _, ntot, cds, cdo, clen) = struct.unpack("<HHHHIIH", apk_bytes[i + 4:i + 22])
    eocd = bytearray(apk_bytes[i:i + 22 + clen])
    blkstart = cd_off + pad
    # o campo cdoffset do EOCD usado no digest aponta para o inicio do signing block
    eocd_dig = bytes(eocd[:16]) + u32(blkstart) + bytes(eocd[20:])
    parte1 = apk_bytes[0:cd_off] + b"\x00" * pad
    content_digest = chunked_digest([
        parte1,
        apk_bytes[cd_off:cd_off + cd_size],
        eocd_dig,
    ])

    # 2. signed data
    digest_record = u32(ALGO_RSA_PKCS1_V15_SHA256) + lp(content_digest)
    signed_data = (
        lp(lp(digest_record))          # sequencia de digests
        + lp(lp(cert_der))             # sequencia de certificados
        + lp(b"")                      # additional attributes (vazio)
    )

    # 3. assinatura sobre o signed data (conteudo, sem o prefixo de tamanho)
    sig = rsa_sign_pkcs1v15_sha256(signed_data, key_pem, workdir)
    assert len(sig) == 256, f"assinatura RSA-2048 deveria ter 256 bytes, tem {len(sig)}"

    sig_record = u32(ALGO_RSA_PKCS1_V15_SHA256) + lp(sig)
    signer = lp(signed_data) + lp(lp(sig_record)) + lp(pubkey_der)
    v2_value = lp(lp(signer))          # seq de signers -> signer

    # 4. o APK Signing Block: cada par e [u64 tamanho_do_par][u32 id][value],
    #    onde tamanho_do_par = 4 + len(value).  (u64, nao u32!)
    pair_payload = u32(V2_BLOCK_ID) + v2_value
    pair = u64(len(pair_payload)) + pair_payload

    size_of_block = len(pair) + 8 + 16
    block = u64(size_of_block) + pair + u64(size_of_block) + SIG_BLOCK_MAGIC
    assert len(block) == size_of_block + 8
    return block


def insert_signing_block(apk_path, out_path, block, pad=0):
    d = open(apk_path, "rb").read()
    i = d.rfind(b"PK\x05\x06")
    (_, _, _, ntot, cdsize, cdoff, clen) = struct.unpack("<HHHHIIH", d[i + 4:i + 22])
    # o bloco (precedido do padding) entra entre a ultima entrada e o CD;
    # o EOCD continua apontando para o CD, agora deslocado
    novo_cdoff = cdoff + pad + len(block)
    eocd = bytearray(d[i:i + 22 + clen])
    eocd[16:20] = u32(novo_cdoff)
    final = d[0:cdoff] + b"\x00" * pad + block + d[cdoff:i] + bytes(eocd)
    open(out_path, "wb").write(final)


# ---------------------------------------------------------------------- main

def main():
    if len(sys.argv) != 6:
        print("uso: repack_apk.py <apk_mod_bruto> <apk_original> <apk_saida> <cert.pem> <key.pem>")
        return 2
    src_mod, src_orig, dst, cert_pem, key_pem = sys.argv[1:6]

    print("[1/6] lendo APKs de origem...")
    mod_entries = read_zip(src_mod)
    orig_entries = read_zip(src_orig)
    print(f"      mod: {len(mod_entries)} entradas | original: {len(orig_entries)} entradas")

    # metas nao-assinatura do original que precisam voltar (services/ etc.)
    mod_names = {e.name for e in mod_entries}
    restored = []
    for e in orig_entries:
        if not e.name.startswith("META-INF/"):
            continue
        if is_signature_entry(e.name):
            continue
        if e.name in mod_names:
            continue
        restored.append(e)
    print(f"[2/6] restaurando {len(restored)} entradas META-INF do original (services/, .version, licencas)")
    for e in restored:
        if e.name.startswith("META-INF/services/"):
            print("        + " + e.name)

    # lista final sem assinatura
    body = [e for e in mod_entries if not is_signature_entry(e.name)] + restored

    # politica de compressao, espelhando o original
    orig_method = {e.name: e.method for e in orig_entries}
    for e in body:
        if e.name == "resources.arsc":
            e.method = 0            # SEMPRE sem compressao
        elif e.name.endswith(".so"):
            e.method = 0            # libs nativas: sem compressao, alinhadas a 4096
        elif e.name in orig_method:
            e.method = orig_method[e.name]
        else:
            e.method = 8
    ra = [e for e in body if e.name == "resources.arsc"]
    print(f"[3/6] resources.arsc -> {'STORED (correto)' if ra and ra[0].method == 0 else 'AUSENTE?!'}")

    workdir = tempfile.mkdtemp(prefix="apksign_")

    # --- assinatura v1: manifest + sf + rsa
    print("[4/6] gerando assinatura v1 (JAR: MANIFEST.MF / .SF / .RSA)...")
    manifest_bytes, sections = build_manifest(body)
    sf_bytes = build_sf(manifest_bytes, sections)
    rsa_bytes = build_rsa(sf_bytes, cert_pem, key_pem, workdir)

    sig_entries = [
        Entry("META-INF/MANIFEST.MF", manifest_bytes, 8, 0),
        Entry(f"META-INF/{SIGNER_NAME}.SF", sf_bytes, 8, 0),
        Entry(f"META-INF/{SIGNER_NAME}.RSA", rsa_bytes, 8, 0),
    ]
    final_entries = body + sig_entries

    tmp_zip = os.path.join(workdir, "aligned.apk")
    cd_off, cd_size, count = write_aligned_zip(final_entries, tmp_zip, log=True)
    print(f"      zip alinhado: {count} entradas, CD em {cd_off}")

    # --- assinatura v2
    print("[5/6] gerando APK Signature Scheme v2...")
    cert_der = subprocess.run(["openssl", "x509", "-in", cert_pem, "-outform", "DER"],
                              capture_output=True, check=True).stdout
    pubkey_der = subprocess.run(["openssl", "rsa", "-in", key_pem, "-pubout", "-outform", "DER"],
                                capture_output=True, check=True).stdout
    apk_bytes = open(tmp_zip, "rb").read()
    # alinhar o inicio do bloco de assinatura em fronteira de 4096, como faz
    # o APK original (isso tambem garante o alinhamento de 4 bytes)
    ALVO = 4096
    pad = (-cd_off) % ALVO
    if pad and pad < 4:
        pad += ALVO          # padding minusculo nao compensa; vai para a proxima pagina
    print(f"      padding de alinhamento antes do bloco: {pad} bytes"
          f" (blkstart {cd_off} -> {cd_off + pad}, mod {ALVO} = {(cd_off + pad) % ALVO})")
    block = build_v2_block(apk_bytes, cd_off, cd_size, cert_der, pubkey_der, key_pem, workdir, pad)
    print(f"      bloco v2: {len(block)} bytes")

    insert_signing_block(tmp_zip, dst, block, pad)
    print(f"[6/6] -> {dst}  ({os.path.getsize(dst)} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
