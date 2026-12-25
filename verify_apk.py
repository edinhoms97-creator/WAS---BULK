#!/usr/bin/env python3
"""verify_apk.py — auditoria independente de um APK assinado (v1 + v2)."""

import hashlib, struct, subprocess, sys, tempfile, os

MAGIC = b"APK Sig Block 42"
CHUNK = 1024 * 1024
ok_all = True

def chk(cond, desc, extra=""):
    global ok_all
    print(("  [PASS] " if cond else "  [FALHA] ") + desc + (("   " + extra) if extra else ""))
    if not cond: ok_all = False
    return cond

def u32(v): return struct.pack("<I", v)

def chunked_digest(sections):
    n = 0; dg = b""
    for sec in sections:
        for off in range(0, len(sec), CHUNK):
            b = sec[off:off+CHUNK]
            dg += hashlib.sha256(b"\xa5" + u32(len(b)) + b).digest(); n += 1
    return hashlib.sha256(b"\x5a" + u32(n) + dg).digest()

def lp(b, o):
    (n,) = struct.unpack("<I", b[o:o+4]); return b[o+4:o+4+n], o+4+n

def audit(path, rotulo):
    global ok_all
    ok_all = True
    print("\n" + "="*74); print(" " + rotulo); print(" " + path); print("="*74)
    d = open(path, "rb").read()
    print(f" tamanho: {len(d)} bytes")

    # ---- estrutura zip / EOCD
    i = d.rfind(b"PK\x05\x06")
    chk(i != -1, "EOCD encontrado")
    (disk, diskcd, nthis, ntot, cdsize, cdoff, clen) = struct.unpack("<HHHHIIH", d[i+4:i+22])
    chk(d[cdoff:cdoff+4] == b"PK\x01\x02", "offset do CD aponta mesmo para o Central Directory")

    # ---- signing block
    chk(d[cdoff-16:cdoff] == MAGIC, "magic 'APK Sig Block 42' presente antes do CD")
    if d[cdoff-16:cdoff] != MAGIC:
        return False
    (size_end,) = struct.unpack("<Q", d[cdoff-24:cdoff-16])
    blkstart = cdoff - (size_end + 8)
    (size_start,) = struct.unpack("<Q", d[blkstart:blkstart+8])
    chk(size_start == size_end, "size_of_block do inicio == do fim", f"({size_end})")
    chk(blkstart % 4 == 0, "bloco de assinatura alinhado a 4 bytes", f"(offset {blkstart})")

    # ---- recursos: resources.arsc
    p = cdoff; found = None; stored_unaligned = 0; total = 0; so_bad = 0
    entries_meta = {}
    for _ in range(ntot):
        (vmade, vneed, flags, method, mtime, mdate, crc, csize, usize,
         fnlen, exlen, comlen, dsk, iattr, eattr, lofs) = struct.unpack("<HHHHHHIIIHHHHHII", d[p+4:p+46])
        name = d[p+46:p+46+fnlen].decode("utf-8")
        entries_meta[name] = (method, usize, lofs)
        l = lofs
        (lfnlen, lexlen) = struct.unpack("<HH", d[l+26:l+30])
        dataoff = l + 30 + lfnlen + lexlen
        if name == "resources.arsc":
            found = (method, dataoff, usize)
        if method == 0:
            if name.endswith(".so"):
                if dataoff % 4096: so_bad += 1
            elif dataoff % 4: stored_unaligned += 1
        total += 1
        p += 46 + fnlen + exlen + comlen
    print(f" entradas no zip: {total}")
    chk(found is not None, "resources.arsc presente")
    if found:
        method, dataoff, usize = found
        chk(method == 0, "resources.arsc esta STORED (sem compressao) -- exigencia Android 11+ com targetSdk>=30",
            f"(method={method}, era 8=DEFLATED antes)")
        chk(dataoff % 4 == 0, "resources.arsc alinhado em fronteira de 4 bytes", f"(offset {dataoff}, mod4={dataoff%4})")
    chk(stored_unaligned == 0, "nenhuma entrada STORED desalinhada a 4 bytes", f"({stored_unaligned} problemas)")
    chk(so_bad == 0, "nenhum .so desalinhado a 4096", f"({so_bad} problemas)")

    # ---- META-INF/services
    sv = [n for n in entries_meta if n.startswith("META-INF/services/")]
    chk(len(sv) > 0, "META-INF/services/ presente (ServiceLoader / kotlinx.coroutines)", f"({len(sv)} arquivos)")
    for n in sorted(sv): print("           - " + n)

    # ---- v1
    v1 = [n for n in entries_meta if n.startswith("META-INF/") and n.upper().endswith((".SF", ".RSA"))]
    chk(len(v1) >= 2, "assinatura v1 presente (.SF + .RSA)", ", ".join(sorted(v1)))

    # ---- parse do bloco v2
    pos = blkstart + 8; end = cdoff - 24; v2 = None; ids = []
    while pos < end:
        (ln,) = struct.unpack("<Q", d[pos:pos+8]); (idv,) = struct.unpack("<I", d[pos+8:pos+12])
        ids.append(hex(idv))
        if idv == 0x7109871A: v2 = d[pos+12:pos+8+ln]
        pos += 8 + ln
    chk(pos == end, "bloco de assinatura bem formado (pares fecham exatamente)")
    print("           ids no bloco: " + ", ".join(ids))
    chk(v2 is not None, "bloco APK Signature Scheme v2 (0x7109871a) presente")
    if v2 is None: return ok_all

    # ---- parse do signer
    seq, o = lp(v2, 0); signer, o2 = lp(seq, 0)
    sd, p1 = lp(signer, 0); sigs, p2 = lp(signer, p1); pk, p3 = lp(signer, p2)
    dig, q = lp(sd, 0); certs, q = lp(sd, q); addl, q = lp(sd, q)
    dd = 0; digests = []
    while dd < len(dig):
        (dl,) = struct.unpack("<I", dig[dd:dd+4]); dd += 4
        (alg,) = struct.unpack("<I", dig[dd:dd+4]); (hl,) = struct.unpack("<I", dig[dd+4:dd+8])
        digests.append((alg, dig[dd+8:dd+8+hl])); dd += 8 + hl
    cc = 0; certlist = []
    while cc < len(certs):
        (cl,) = struct.unpack("<I", certs[cc:cc+4]); cc += 4
        certlist.append(certs[cc:cc+cl]); cc += cl
    ss = 0; siglist = []
    while ss < len(sigs):
        (sl,) = struct.unpack("<I", sigs[ss:ss+4]); ss += 4
        (alg,) = struct.unpack("<I", sigs[ss:ss+4]); (gl,) = struct.unpack("<I", sigs[ss+4:ss+8])
        siglist.append((alg, sigs[ss+8:ss+8+gl])); ss += 8 + gl
    print(f"           digests={[(hex(a),len(h)) for a,h in digests]} certs={[len(c) for c in certlist]} "
          f"sigs={[(hex(a),len(s)) for a,s in siglist]} pubkey={len(pk)}")

    chk(len(digests) == 1 and digests[0][0] == 0x0103, "algoritmo de digest = 0x0103 (RSASSA-PKCS1-v1_5 / SHA-256)")
    chk(len(siglist) == 1 and siglist[0][0] == 0x0103, "algoritmo de assinatura = 0x0103 (RSASSA-PKCS1-v1_5 / SHA-256)")
    chk(len(siglist[0][1]) == 256, "assinatura RSA-2048 (256 bytes)")

    # ---- RECOMPUTAR o content digest
    eocd = bytearray(d[i:i+22+clen])
    eocd_dig = bytes(eocd[:16]) + u32(blkstart) + bytes(eocd[20:])
    calc = chunked_digest([d[0:blkstart], d[cdoff:cdoff+cdsize], eocd_dig])
    chk(calc == digests[0][1], "CONTENT DIGEST recalculado == gravado no bloco",
        f"\n           calc   = {calc.hex()}\n           gravado= {digests[0][1].hex()}")

    # ---- VERIFICAR a assinatura RSA sobre o signed data
    w = tempfile.mkdtemp()
    open(w+"/pub.der","wb").write(pk)
    open(w+"/msg.bin","wb").write(sd)
    open(w+"/sig.bin","wb").write(siglist[0][1])
    open(w+"/cert.der","wb").write(certlist[0])
    r = subprocess.run(["openssl","rsa","-pubin","-inform","DER","-in",w+"/pub.der",
                        "-noout","-modulus"], capture_output=True)
    chk(r.returncode == 0, "chave publica do bloco e um RSA valido")
    v = subprocess.run(["openssl","dgst","-sha256","--",], capture_output=True)
    # verificar: extrair chave publica do CERTIFICADO e comparar com a pubkey do bloco
    subprocess.run(["openssl","x509","-inform","DER","-in",w+"/cert.der","-pubkey","-noout","-out",w+"/certpub.pem"],capture_output=True)
    subprocess.run(["openssl","rsa","-pubin","-inform","DER","-in",w+"/pub.der","-out",w+"/blkpub.pem","-outform","PEM"],capture_output=True)
    a=open(w+"/certpub.pem","rb").read().strip(); b=open(w+"/blkpub.pem","rb").read().strip()
    chk(a == b, "chave publica do bloco == chave publica do certificado (coerencia)")

    # verificar a assinatura RSA de fato
    open(w+"/sig64.b64","wb").write(b"")
    r2 = subprocess.run(["openssl","dgst","-sha256","-verify",w+"/blkpub.pem",
                         "-signature",w+"/sig.bin",w+"/msg.bin"], capture_output=True)
    chk(r2.returncode == 0, "ASSINATURA RSA sobre o signed data VERIFICA",
        "  " + (r2.stdout.decode().strip() or r2.stderr.decode().strip()))

    print("\n  certificado usado:")
    r3 = subprocess.run(["openssl","x509","-inform","DER","-in",w+"/cert.der","-noout",
                         "-subject","-issuer","-dates","-fingerprint","-sha256"], capture_output=True)
    for line in r3.stdout.decode().strip().split("\n"): print("           " + line)

    print("\n  resultado:", "TODAS AS VERIFICACOES PASSARAM" if ok_all else "HA FALHAS")
    return ok_all

if __name__ == "__main__":
    ok = True
    for j, p in enumerate(sys.argv[1:]):
        ok &= audit(p, "MOD CORRIGIDO" if j == 0 else "ORIGINAL (referencia)")
    sys.exit(0 if ok else 1)
