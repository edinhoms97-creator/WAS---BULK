# WAS Bulk Mod — clone paralelo do Bulk Sender for Marketing v88.05

Clone **instalável em paralelo** com o app original, com melhorias inspiradas no Was a
Sender, controle por notificação (sem janela flutuante) e modo opcional de envio via
**Termux** com worker local em `http://127.0.0.1:3000`.

| | Original v88.05 | Este clone |
|---|---|---|
| Package name | `bulksenderwa.marketingviawa.wabulksender` | **`com.bulksender.mod.pro`** |
| Rótulo do app | (original) | **`WAS Bulk Mod`** |
| `authorities` | `bulksenderwa….*` | **`com.bulksender.mod.pro.*`** |
| Assinatura | original do autor | **nova (keystore próprio)** |
| Convivem instalados? | — | **Sim, lado a lado** |

---

## ⚠️ Leia antes de instalar

Trocar o `package name` cria um **app completamente independente**:

* instala **sem conflito** com o original (nenhum `INSTALL_FAILED_CONFLICTING_PROVIDER`);
* tem **assinatura nova**, então **não herda dados, campanhas nem configurações** do APK
  original — começa zerado;
* o WhatsApp e o Android passam a tratar os dois como apps distintos. Se você usa o modo
  por **acessibilidade**, vai precisar habilitar o serviço de acessibilidade **do clone**
  (o Android lista os dois com o mesmo nome de serviço).

---

## Como foi obtido e reconstruído

1. O APK foi baixado do link do Dropbox fornecido
   (`bulksenderwa.marketingviawa.wabulksender-105.apk`, 71 MB) — está em `dropbox/`.
2. Descompilado com apktool 2.4.1 → `decoded/`.
3. Todas as alterações estão aplicadas em `decoded/` (smali + resources + manifest).
4. Reconstruído, reempacotado e assinado.

### O detalhe técnico do `classes2.dex`

O APK original é protegido por um packer (`np/protect`, classes com nomes Unicode
ofuscados). Ao descompilar, o arquivo `smali_classes2/np/protect/????.smali` sai
**corrompido** (55.722 bytes NUL no meio e um trecho começando no meio de uma instrução),
e o apktool 2.4.1 **não consegue remontá-lo** — isso acontece até com o APK original
intacto, sem nenhuma alteração.

Solução adotada (e reproduzida no `build_mod.sh`): remontar `classes.dex`, `classes3.dex` e
`classes4.dex` a partir do smali alterado e **reaproveitar o `classes2.dex` binário do APK
original**, injetando-o de volta no pacote. O packer continua funcionando e nossas alterações
(nas outras dexes) também.

Outros ajustes necessários para o apktool 2.4.1 (Framework 1 = API 29) conseguir buildar um
APK de `compileSdkVersion 34`:

* itens duplicados removidos de `values-hdpi/styles.xml`;
* `res/color-v31/` e `values-v31/colors.xml` removidos (paleta *Material You* dinâmica,
  API 31, incompatível com o Framework 1 do apktool antigo) junto das entradas
  correspondentes em `public.xml`;
* cores `@android:color/…` não públicas e referências a `material_dynamic_*` /
  `m3_ref_palette_*` substituídas por literais dentro dos `<color>`;
* `android:dataExtractionRules`, `android:compileSdkVersion*` removidos do manifest
  (atributos que o Framework 1 não conhece; não afetam instalação nem execução);
* `res/values-night/styles.xml` recebeu `parent`.

> Nada disso altera comportamento do app — são só os pontos onde o apktool 2.4.1 é mais
> antigo que o SDK usado pelo autor original.

---

## Build e assinatura

```bash
./build_mod.sh        # gera build/WAS-Bulk-Mod-v88.05.apk já assinado
./print_info.sh all   # confere package, label e authorities do APK gerado
```

O script usa o JRE em `tools/jre/jre` e o apktool em `tools/apktool-jar/`. O keystore é
criado automaticamente em `build/sign/wasmod.keystore`
(alias `wasbulkmod`, senha `wasbulkmod`).

**Assinatura manual**, se preferir fazer na sua máquina:

```bash
keytool -genkeypair -v -keystore wasmod.keystore -alias wasbulkmod \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass wasbulkmod -keypass wasbulkmod \
  -dname "CN=WAS Bulk Mod, OU=Mod, O=WAS Bulk Mod, L=Sao Paulo, ST=SP, C=BR"

jarsigner -keystore wasmod.keystore -storepass wasbulkmod -keypass wasbulkmod \
  -sigalg SHA256withRSA -digestalg SHA-256 WAS-Bulk-Mod-v88.05.apk wasbulkmod
```

Para assinar com **apksigner** (recomendado pela Google, assinatura v2/v3 pura), basta ter
o Android SDK build-tools:

```bash
zipalign -f -p 4 unsigned.apk aligned.apk
apksigner sign --ks wasmod.keystore --ks-pass pass:wasbulkmod aligned.apk
```

---

## O que foi implementado

Tudo vive em `decoded/smali/bulksenderwa/marketingviawa/wabulksender/mod/` e é acionado
pelo botão flutuante **MOD** injetado em `MainActivity` e `SettingActivity`.

### 1. Clone paralelo
* `package` → `com.bulksender.mod.pro`; todos os `authorities` de `FileProvider`,
  `CaocInitProvider`, `MobileAdsInitProvider`, `FirebaseInitProvider` e `InitializationProvider`
  reescritos para o novo pacote (evita `INSTALL_FAILED_CONFLICTING_PROVIDER`);
* `app_name` → `WAS Bulk Mod`.

### 2. Validação da fila no estilo Was a Sender (offline) — `ModCampaign.smali`
Aplicada em `SendMessageScreen.onInsert` **antes** de gravar `campNormalBundle` e subir o
serviço:
* normaliza números (remove não-dígitos e prefixo `00`, aplica `countryCode` quando falta DDI);
* remove **duplicados**;
* remove **inválidos** (fora de 10–15 dígitos);
* remove **suprimidos** (lista persistente de opt-out/falhas);
* grava um relatório no log local (`total / mantidos / inválidos / duplicados / suprimidos`);
* se sobrarem **0 contatos**, a campanha **não inicia** e o usuário recebe uma mensagem
  explícita — nunca um toast genérico.

Lista de supressão persistente e variáveis/spintax ficam em `ModValidate.smali`:
`normalizePhone`, `isValidPhone`, `suppress`/`unsuppress`/`isSuppressed`, `applyVars`
(`{nome}`, `{numero}`, `{phone}`, `{saudacao}` por horário) e `spin` (spintax `{a|b|c}`) —
tudo local, sem rede.

### 3. Rotatividade de até 6 mensagens com auto-save — `ModPrefs` + `ModSlotWatcher`
* 6 slots **M1..M6** na tela do mod;
* **auto-save** via `TextWatcher` (não existe botão "Salvar");
* modos **sequencial** (1→2→…→6, com volta) e **aleatório sem repetir seguido**;
* **slots vazios são ignorados** na escolha;
* `pickSlot()` devolve `-1` quando nenhum slot tem texto e o texto original da campanha é usado.

O texto final é montado em `ModSend.prepareText()` e aplicado ao campo `sentText` do serviço
nos dois pontos onde o app define a mensagem por contato (caminhos de documento/imagem e de
texto).

### 4. Ordem padrão: IMAGEM antes da mensagem — `ModHooks.isImageFirst`
O app original decidia por `isCaptionWithImageEnabled`, cujo padrão era **texto primeiro**.
Agora, com mídia anexada, o padrão é **imagem → texto**:
* `isImageFirst()` (padrão `true`) governa a chamada em `MsgSendService`;
* `sendOneImageAndText()` envia a imagem com o texto como legenda (`IsCaptionWithImage=true`);
* se o usuário ligar "texto antes da imagem" nos ajustes, `applyOrderForText()` grava
  `IsCaptionWithImage=false` antes do texto — e a acessibilidade dispara `ACTION_SEND_FILE`
  com a imagem logo em seguida (ordem texto → imagem de verdade, não só um rótulo).

### 5. Controle e progresso na notificação (sem menu fixo na tela) — `ModNotify` + `ModControlReceiver`
* os dois overlays flutuantes do app (`DialogsViews.addExpandProgressView` e
  `addTransparentOverlay`) são **suprimidos** quando "ocultar overlay" está ligado (padrão);
* a notificação persistente do `ForegroundService` mostra **X/Y** e a etapa
  (`Enviando`, `Pausado`, `Modo Termux`), com botões **Pausar**, **Retomar** e **Parar**;
* layout escuro e claro (`notification_dark_view` / `notification_light_view`, que já existiam
  no app e foram completados com `progress` e `stage`);
* canal próprio **`WAS Bulk Mod`**, `setOngoing(true)`, `setOnlyAlertOnce(true)`;
* `POST_NOTIFICATIONS` é solicitada em runtime (API 33+) ao abrir os ajustes e ao iniciar
  uma campanha — sem ela a notificação não apareceria.

### 6. Checkpoint por etapa (retomada sem duplicar imagem) — `ModHooks`
Persistido de forma **atômica** (`SharedPreferences`, arquivo `was_mod_prefs`) a cada
transição: `cp_index`, `cp_total`, `cp_image_sent`, `cp_text_sent`, `cp_last_slot`.

* `onImageStart` / `onTextStart` gravam o índice atual;
* `markImageSent` / `markTextSent` gravam cada etapa ao final do respectivo método de envio;
* `onContactDone` (injetado no único ponto onde `currentIndex` avança) só limpa o contato
  quando as etapas exigidas terminaram;
* **regra obrigatória de retomada**: `mustSkipImage()` — se `imageSent == true` **e**
  `textSent == false`, o fluxo vai **direto ao envio do texto** e **não reenvia a imagem**;
* `blockIfPaused()` segura a thread de envio enquanto pausado (notificação já atualizada),
  para o usuário atender o cliente.

### 7. Modo opcional Termux (sem janela flutuante) — `TermuxConnectActivity` + `ModSend`
Na tela de ajustes há o botão **Conectar via Termux (sem janela flutuante)**, que abre uma
tela com:
* o **comando único** para colar no Termux + botão **Copiar comando**;
* botão **Abrir Termux / iniciar worker** (usa `RUN_COMMAND` e cai para abrir o app se
  `allow-external-apps` estiver bloqueado);
* **Testar conexão**, **Parear**, **Status** e **Enviar teste via Termux**;
* resultado **HTTP literal** na tela + botão **Copiar erro/resultado**;
* **switch "Enviar campanhas via Termux"** — ao ligar, os envios de texto passam pelo worker.

O cliente HTTP (`ModTermuxClient`) fala com `http://127.0.0.1:3000` e devolve sempre o
**código HTTP + corpo literal** (ou o erro de conexão), que é o que a tela exibe. Se o
worker estiver offline/não pareado, `ModSend.tryTermuxText()` registra o erro e faz
**fallback para o modo local** automaticamente.

O worker (`termux/worker.js`, embutido no comando) foi **executado e testado** durante o
desenvolvimento. Comportamento verificado:

| requisição | resposta |
|---|---|
| `GET /health` | `200 {"ok":true,"service":"was-termux-worker","paired":…}` |
| `POST /send` sem parear | `409 {"error":"not_paired",…}` |
| `POST /pair` | `200 {"ok":true,"paired":true}` |
| `POST /pair` repetido | `409 {"error":"already_paired",…}` |
| número inválido | `400 {"error":"invalid_phone",…}` |
| `media` | `501 {"error":"media_not_supported",…}` |
| JSON inválido | `400 {"error":"invalid_json"…}` |
| envio com `am` falhando | `500 {"error":"intent_failed","message":"spawn am ENOENT"}` |
| rota inexistente | `404 {"error":"not_found",…}` |
| `OPTIONS` | `204` + `Access-Control-Allow-Origin: *` |

O comando de copiar-e-colar foi validado com `bash -n`, executado de fato e o worker subiu
respondendo — sem erro de aspas nem de subshell.

### 8. Modo escuro
* `ModPrefs.isDarkMode` / `setDarkMode`;
* aplicado em `BaseApplication.onCreate` (antes de qualquer Activity) via
  `AppCompatDelegate.setDefaultNightMode`;
* alternável no switch **Modo escuro** da tela do mod (a tela se recria na hora);
* os layouts do mod usam as cores do app, que **já têm variante noturna**
  (`white` → `#161616`, `titleTextColor` → `#f0f0f0`), e as caixas de log usam
  `@color/modLogBg` criado com versão clara e escura.

### 9. Manifest, notificações e diagnóstico
* `POST_NOTIFICATIONS`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_DATA_SYNC`, `INTERNET`
  presentes no APK final;
* `MsgSendService` mantém `foregroundServiceType="dataSync"`;
* `ModLog` grava em `files/mod_log.txt` com data/hora e contexto — **nunca toast genérico**;
  há **Copiar log** e **Limpar log** na tela do mod.

---

## Estrutura

```
build_mod.sh          rebuild + assinatura (reproduz o APK)
print_info.sh         confere package/label/authorities do APK gerado
dropbox/              APK original baixado do link
decoded/              projeto apktool com TODAS as alterações
  AndroidManifest.xml     clone: package, authorities, permissoes, activities do mod
  res/                    layouts do mod, cores night-aware, ids declarados
  assets/termux_setup.txt comando de setup do worker
  smali/…/mod/            26 classes do mod (listadas abaixo)
build/WAS-Bulk-Mod-v88.05.apk   <- APK final assinado
termux/worker.js       worker local (mesmo codigo embutido no app, testado)
termux/setup.sh        setup completo no Termux (testado)
```

Classes do mod:

| arquivo | responsabilidade |
|---|---|
| `ModPrefs` | estado do mod (dark, overlay, ordem, Termux, pausa, checkpoint, slots) |
| `ModValidate` | normalização, validação, supressão, variáveis, spintax |
| `ModCampaign` | valida/dedup/blacklist da fila antes de iniciar |
| `ModNotify` | notificação de progresso com Pausar/Retomar/Parar |
| `ModControlReceiver` | trata as ações da notificação |
| `ModHooks` | checkpoint por etapa, pausa, ordem, retomada sem duplicar imagem |
| `ModSend` | rotatividade + vars/spintax + envio via Termux com fallback |
| `ModTermuxClient` / `ModTermuxTask` | HTTP para `127.0.0.1:3000` fora da thread de UI |
| `ModSettingsActivity` + `$1..$3` | tela de ajustes do mod |
| `TermuxConnectActivity` + `$1..$8` | tela de conexão/pareamento Termux |
| `ModSlotWatcher` | auto-save dos 6 slots |
| `ModMenu` + `$1` | botão flutuante MOD, modo escuro, permissão de notificação |
| `ModUi` | helpers de UI (ids por nome, toast, clipboard) |
| `ModLog` | log local copiável |

Pontos de injeção no app original: `BaseApplication.onCreate` (modo escuro),
`MainActivity.onCreate` e `SettingActivity.onCreate` (botão MOD), `SendMessageScreen.onInsert`
(validação + permissão), `MsgSendService.onCreate/onDestroy/onStartCommand` e os métodos
`sendOneImageAndText`, `sendTextMessage` e o avanço de `currentIndex`, `DialogsViews`
(supressão dos overlays).

---

## Limitações conhecidas

* **Envio de mídia pelo Termux** não é suportado (responde `501` com a explicação) — a ponte
  dispara um intent `wa.me`, que só carrega texto. Imagens continuam pelo modo local.
* A **ordem texto → imagem** depende do mesmo encadeamento por acessibilidade do app
  original (`ACTION_SEND_FILE` após o texto); se o WhatsApp mudar os IDs de tela, esse
  caminho herda a mesma fragilidade do app original.
* Os ajustes do mod usam `SharedPreferences` próprio (`was_mod_prefs`) e são independentes
  dos dados do app original.
* Não foi possível testar em aparelho físico neste ambiente: o APK foi validado por
  reconstrução, conferência do manifest/recursos/ids no binário final e execução real do
  worker Termux. Vale testar num aparelho antes de usar em produção.
