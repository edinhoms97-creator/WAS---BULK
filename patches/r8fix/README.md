# r8fix — correção do NoSuchMethodError (setDefaultNightMode) e métodos de notificação removidos pelo R8

Causa: o R8 do APK original removeu de `AppCompatDelegate` e de `NotificationCompat$Builder` / `NotificationManagerCompat` os métodos que o original não usa. O mod chamava esses métodos, gerando `NoSuchMethodError` ao abrir Mod Settings e ao iniciar o serviço de envio.

Correção: troca por APIs do framework Android (não encolhidas):
- `AppCompatDelegate.setDefaultNightMode` -> `UiModeManager.setApplicationNightMode` (API 31+; no startup e em `ModNativeUi.applyDarkMode`).
- `NotificationCompat.Builder` -> `Notification.Builder` (`ModNotify.newBuilder`, canal só em API 26+).
- `NotificationManagerCompat` -> `NotificationManager` (`ModNotify.manager`).

Arquivos (smali, a partir do APK v3 decodificado):
- application/BaseApplication.smali
- mod/ModNativeUi.smali
- mod/ModNotify.smali
- mod/ModHooks.smali

Reprodução: `scripts: .github/scripts/fix_r8_stripped_apis.py <raiz_decodificada>` aplicado sobre o decode do v3; build: remover smali_classes2, `apktool b`, reinjetar classes2.dex original, assinar (repack_apk.py). Verificação: `.github/scripts/audit_missing_methods.py <raiz>` (v3: 10 faltando; novo: 0).
