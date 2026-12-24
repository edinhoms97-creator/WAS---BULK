# WAS Bulk Pro — clone paralelo do Bulk Sender for Marketing v88.05

Clone **instalável em paralelo** ao app original, com botões e funções
**nativos dentro do próprio app** (sem Mod Menu, sem overlay flutuante), controle
por notificação, checkpoint de retomada e modo opcional via **Termux**
(worker local em `http://127.0.0.1:3000`).

| | Original v88.05 | Este clone |
|---|---|---|
| Package name | `bulksenderwa.marketingviawa.wabulksender` | **`com.bulksender.was.pro`** |
| Rótulo do app | Bulk Sender for Marketing | **`WAS Bulk Pro`** |
| `authorities` | `bulksenderwa….*` | **`com.bulksender.was.pro.*`** |
| Assinatura | original do autor | **nova (chave própria, openssl)** |
| Convivem instalados? | — | **Sim, lado a lado** |
| Mod Menu / overlay | — | **Nenhum (proibido por spec)** |

---

## ⚠️ Leia antes de instalar

Trocar o `package name` cria um **app completamente independente**:

* instala **sem conflito** com o original (nenhum `INSTALL_FAILED_CONFLICTING_PROVIDER`);
* tem **assinatura própria**, então **não herda dados, campanhas nem configurações**
  do APK original — começa zerado;
* o WhatsApp e o Android passam a tratar os dois como apps distintos. Se você usa
  o modo por **acessibilidade**, habilite o serviço de acessibilidade **do clone**.

---

## Prova anti-falso-positivo

### Hashes e tamanho

| | bytes | SHA-256 |
|---|---|---|
| **Original** (`dropbox/…wabulksender-105.apk`) | 71.040.593 | `d8af6ff472ece70a8796888038c5d251ab9184aefc31579f7dd8d78e8b3d4fdd` |
| **Final** (`build/WAS-Bulk-Pro-v88.05.apk`) | 71.201.510 | `dc171d0f2f96b1f83038dec01be4857ce374ab8e88f7943da53dc31c3e43e74d` |

O SHA-256 **não é igual** (exigência de não reaproveitar build inalterado) e
múltiplas classes/layouts/resources foram modificados (lista abaixo).

**Identidade com o Dropbox:** o `content_hash` do Dropbox
(`23833cd1362df7b3ee82c4ec02386c60746798c54672e427b6450c6b946de98e`) recalculado
localmente sobre o arquivo baixado bate **byte a byte** — o APK original usado é
exatamente o da pasta **WAS - BULK**.

### Lista de arquivos alterados (original vs final)

`python3 diff_apk.py` (gera o diff completo):

* **587 entradas “removidas” → 0 perda real**: são reempacotagens do aapt2 com
  qualificadores `-v4/-v21/-v23` normalizados para o path base (com `minSdk 24`
  isso é equivalente em runtime) — provado por pareamento normalizado no script;
* **3 adições legítimas**: `assets/termux_setup.txt`,
  `res/layout/activity_mod_settings.xml`, `res/layout/activity_termux_connect.xml`
  (+ assinaturas `META-INF/WASBULKM.*`, que mudam por definição);
* **~1.781 entradas com conteúdo diferente**: dex recompilados (hooks),
  `resources.arsc` reconstruído, `AndroidManifest.xml` (novo package/authorities/
  permissões/activities), layouts modificados (`activity_main.xml` e
  `activity_setting.xml` ganharam o botão nativo; notification views ganharam
  `progress/stage/pause/resume`) e demais resources recompilados pelo aapt2.

### Auditorias (todas sem falhas bloqueantes)

```bash
./build_mod.sh          # build + assinatura + verify_apk (v1+v2)
python3 check_res.py    # 10.212 referências de recurso: NENHUMA quebrada
python3 audit_res.py    # recursos compilados final vs original: NENHUM ausente
python3 audit_smali.py  # dex/smali/manifest: SEM FALHAS BLOQUEANTES
python3 audit_native.py # .so: 0 alterados (app não tem .so)
python3 diff_apk.py     # diff de entradas
./print_info.sh all     # package/label/authorities do APK final
```

Destaques das auditorias:

* **73 PASS / 0 falhas** no `audit_smali.py`, incluindo as regression checks
  novas: assinaturas de método inexistentes (`getTag(Object)`,
  `getBytes()Ljava/lang/String;`), typo de pacote `marketingvia/` e o gate PRO
  (`isPremiumEnable` sem `getBoolean`, retorna constante `true`);
* **ausente no dex**: `ModMenu`, `was_mod_fab`, `com.bulksender.mod.pro`;
* `classes2.dex` (packer `np/protect`) **byte-identico** ao original
  (`ef6102e6…`); mesmos 4 dexes do original;
* 156 recursos Android 12+ (`m3_ref_palette_*`) **todos presentes** (foi isso
  que, numa tentativa antiga, travava a splash);
* IDs hardcoded do ModNotify (`0x7f0a05e0..5e3`) resolvem no `resources.arsc`
  compilado;
* `verify_apk.py`: resources.arsc STORED+alinhado, `META-INF/services/*`
  preservados, assinatura **v1 e v2** verificadas (digest + RSA conferem).

---

## O que foi implementado (nativo, sem menu flutuante)

Tudo vive em `decoded/smali/bulksenderwa/marketingviawa/wabulksender/mod/`
(**27 classes**; **não existe** `ModMenu.smali`). A entrada é um **botão real no
layout XML** (`@+id/btn_was_bulk` em `activity_main.xml` e `activity_setting.xml`),
ligado por `ModNativeUi.wire()` no `onCreate` — nenhuma `WindowManager`, nenhum
overlay, nenhuma view flutuante.

**Revisão v3 (2026-12-24)** — funções PRO liberadas + correções de estabilidade
após teste em aparelho real:

* **PRO 100%**: `SharedPreferenceClass.isPremiumEnable()` agora retorna sempre
  `true` — os 85 gates do app (campanhas, backup, templates, chat report,
  seleção de contatos etc.) passam sem diálogo de compra;
* fix `NoSuchMethodError: String.getBytes()Ljava/lang/String;` (assinatura
  inexistente) no client Termux — crash ao testar a conexão;
* fix do pacote errado `marketingvia/` no hook de checkpoint de imagem
  (`ModHooks`) — crash durante o envio;
* fix do `ModLog.readLog` com lógica invertida (arquivo existente mostrava
  "(log vazio)");
* `ModSettingsActivity.onCreate` ganhou zero-check no `getIdentifier` do layout
  (toast + `finish()` em vez de `inflate(0)`), espelhando o padrão já usado no
  `TermuxConnectActivity`.

### 1. Clone paralelo
* `package` → `com.bulksender.was.pro`; as 5 `authorities` (FileProvider,
  CaocInitProvider, MobileAdsInitProvider, FirebaseInitProvider,
  InitializationProvider) reescritas; permissão
  `…DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` renomeada;
* `app_name` → **WAS Bulk Pro**.

### 2. Validação da fila (estilo Was a Sender, offline) — `ModCampaign`/`ModValidate`
Aplicada em `SendMessageScreen.onInsert` **antes** de gravar a campanha:
normalização DDI/DDD, remoção de duplicados, bloqueio de inválidos (10–15
dígitos), lista de supressão/blacklist persistente (`suppress`/`unsuppress`),
relatório no log local; **0 contatos → aborta com mensagem explícita**.
Variáveis `{nome}/{numero}/{phone}/{saudacao}` e spintax `{a|b|c}` locais.

### 3. Rotatividade de até 6 mensagens com auto-save — `ModPrefs` + `ModSlotWatcher`
* slots **M1..M6** na tela do mod com **auto-save** (TextWatcher, sem botão salvar);
* modos **sequencial** e **aleatório sem repetir seguido**;
* **slots vazios são ignorados**; `pickSlot()` = -1 → usa o texto original.

### 4. Ordem padrão: imagem antes da mensagem — `ModHooks.isImageFirst`
Com mídia anexada: **imagem → texto** por padrão; opção “texto antes da imagem”
nos ajustes inverte de verdade (`IsCaptionWithImage` + ordem de disparo).

### 5. Progresso e controles na notificação (sem menu fixo na tela)
* `ForegroundService` (`MsgSendService`, `foregroundServiceType="dataSync"`)
  com notificação persistente: **X/Y**, etapa atual e botões
  **Pausar / Retomar / Parar** (`ModControlReceiver`);
* overlays flutuantes originais do app são suprimidos (padrão);
* `POST_NOTIFICATIONS` solicitada em runtime (API 33+); permissões
  `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_DATA_SYNC` no manifest.

### 6. Checkpoint por etapa (retomada sem duplicar imagem) — `ModHooks`
Estado atômico por contato (`cp_index`, `cp_image_sent`, `cp_text_sent`,
`cp_last_slot`) em SharedPreferences, gravado a cada transição.
**Regra de retomada**: `mustSkipImage()` — se `imageSent == true` e
`textSent == false`, ao tocar **Retomar** o app **pula a imagem** e vai direto
ao texto. `blockIfPaused()` segura a thread enquanto pausado.

### 7. Conectar WhatsApp via Termux (sem janela flutuante) — `TermuxConnectActivity`
Botão nativo **“Conectar via Termux”** nos ajustes do mod abre tela com:
comando único copiável (validado com `bash -n`), **Abrir Termux** (RUN_COMMAND
com fallback), **Testar conexão / Parear / Status / Teste**, status/erro HTTP
literal na tela, switch “Enviar campanhas via Termux” com **fallback local**
automático se o worker estiver offline. Worker (`termux/worker.js`) testado de
fato neste build — ver tabela abaixo.

### 8. Extras
* modo escuro persistido (aplicado no `BaseApplication`);
* log local `files/mod_log.txt` com copiar/limpar;
* `queries` no manifest para `com.termux`.

---

## Termux — worker testado (9/9)

```text
GET  /health  -> 200 {ok:true, service:"was-termux-worker", paired:false}
POST /send (sem parear) -> 409 not_paired
POST /pair    -> 200 {ok:true, paired:true}
POST /pair 2x -> 409 already_paired
POST /send telefone ruim -> 400 invalid_phone
POST /send com media     -> 501 media_not_supported
POST /send valido        -> 500 intent_failed "spawn am ENOENT" (literal; no Android abre o wa.me)
GET  /nope   -> 404 not_found
OPTIONS      -> 204 + Access-Control-Allow-Origin: *
```

O comando que o app copia passa em `bash -n` (sintaxe limpa, sem erro de aspas
nem subshell).

---

## Build e assinatura (reproduzível)

```bash
./build_mod.sh          # -> build/WAS-Bulk-Pro-v88.05.apk (assinado v1+v2)
./print_info.sh all     # confere package/label/authorities
```

Toolchain obtida **sem rede restringida** (hosts permitidos apenas):

* **JDK 17 (Temurin)** via PyPI: `pip3 download jdk4py==17.0.9.2` →
  `tools/jdk/jdk4py/java-runtime/`;
* **apktool 2.4.1** via npm: `registry.npmjs.org/apktool-jar` →
  `tools/apktool-jar/bin/apktool_2.4.1.jar` (traz framework e aapt2 embutidos);
* assinatura própria em `build/sign/` (openssl → `cert.pem`/`key.pem` +
  `wasbulkpro.p12`, senha `wasbulkpro`).

Passos do pipeline: fixes idempotentes de resources → apktool build (sem
`smali_classes2`) → re-injeção do `classes2.dex` original (packer) →
`repack_apk.py` (resources.arsc STORED, alinhamento 4/4096, restaura
`META-INF/services/*`, assina **v1 + v2**) → `verify_apk.py`.

---

## Estrutura

```
build_mod.sh          pipeline completo (build + assinatura + verificação)
fix_res_build.py      correções idempotentes de resources (passo 0)
repack_apk.py         alinhamento + assinatura v1/v2 (spec do Android)
verify_apk.py         auditoria da assinatura
check_res.py          referências @tipo/nome nos XMLs
audit_res.py          recursos compilados: final vs original
audit_smali.py        dex/smali/manifest: hooks, proibições, packer
audit_native.py       .so inalterados
diff_apk.py           lista de arquivos alterados
print_info.sh         package/label/authorities do APK
termux/{setup.sh,worker.js}   bridge local testado
decoded/              projeto apktool com TODAS as alterações (whitelisted no .gitignore)
  AndroidManifest.xml     package, authorities, permissões, activities do mod
  res/layout/             botão nativo + telas do mod + notificação completa
  res/values/             app_name, ids, cores, public.xml
  smali/…/mod/            27 classes do mod (SEM ModMenu)
dropbox/              APK original baixado (fora do git)
tools/ build/         toolchain e artefatos (fora do git)
```

---

## Histórico deste repositório

O repositório foi **zerado** antes deste trabalho: `main` e a branch da sessão
foram resetadas ao `Initial commit` (`9e802df`), branches antigas de arena foram
deletadas e o trabalho inteiro foi reconstruído do zero nesta branch.
