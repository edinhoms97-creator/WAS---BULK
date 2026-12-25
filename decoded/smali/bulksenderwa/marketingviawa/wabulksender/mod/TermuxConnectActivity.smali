.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
.super Landroidx/appcompat/app/AppCompatActivity;

# WAS Bulk Mod — tela "Conectar via Termux (sem janela flutuante)".
# Mostra o comando unico para colar no Termux, permite copiar, abrir o Termux,
# testar conexao, parear, ver status, enviar um teste e ligar/desligar o modo Termux.
# Erros HTTP sao exibidos literalmente, com botao de copiar.

# instance fields
.field private lastResult:Ljava/lang/String;

.field private setupCommand:Ljava/lang/String;

# direct methods
.method public constructor <init>()V
    .locals 1
    const-string v0, ""
    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->lastResult:Ljava/lang/String;
    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->setupCommand:Ljava/lang/String;
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
    return-void
.end method

# le o asset com o comando de setup do worker Termux
.method private readAsset(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1    # nome do asset
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v2, 0x1000
    new-array v2, v2, [B
    :loop
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I
    move-result v3
    const/4 v4, 0x0
    if-gt v3, v4, :write
    goto :done_read
    :write
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :loop
    :done_read
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    new-instance v0, Ljava/lang/String;
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
    const-string v2, "UTF-8"
    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-object v0
    :catch_0
    move-exception v0
    const-string v0, "# Nao foi possivel ler o comando (asset termux_setup.txt ausente)."
    return-object v0
.end method

# monta o comando unico de copiar-e-colar no Termux (uma linha, sem aspas problematicas)
.method private buildSetupCommand()Ljava/lang/String;
    .locals 3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
        const-string v2, "mkdir -p ~/was-worker ~/.termux && printf 'allow-external-apps=true\\n' >> ~/.termux/termux.properties && termux-reload-settings && pkill -f was-worker 2>/dev/null; node -e \"const H=require('http'),{execFile}=require('child_process');H.createServer((q,s)=>{s.setHeader('Access-Control-Allow-Origin','*');s.setHeader('Access-Control-Allow-Methods','GET,POST,OPTIONS');s.setHeader('Access-Control-Allow-Headers','Content-Type');const J=(c,o)=>{s.writeHead(c,{'Content-Type':'application/json'});s.end(JSON.stringify(o))};if(q.method==='OPTIONS'){s.writeHead(204);return s.end()}let b='';q.on('data',c=>b+=c);q.on('end',()=>{let j={};try{j=b?JSON.parse(b):{}}catch(e){}const P=new URL(q.url,'http://127.0.0.1').pathname;if(P==='/health')return J(200,{ok:true,service:'was-termux-worker',paired:globalThis.p===true});if(P==='/status')return J(200,{ok:true,paired:globalThis.p===true});if(P==='/pair'){if(globalThis.p===true)return J(409,{ok:false,error:'already_paired',message:'Worker ja pareado. Reinicie o worker para parear de novo.'});globalThis.p=true;return J(200,{ok:true,paired:true})}if(P==='/send'){if(globalThis.p!==true)return J(409,{ok:false,error:'not_paired',message:'Toque em Parear no app antes de enviar.'});const n=String(j.phone==null?'':j.phone).replace(/[^0-9]/g,'');if(n.length<10||n.length>15)return J(400,{ok:false,error:'invalid_phone',message:'Numero invalido: '+j.phone});if(j.media)return J(501,{ok:false,error:'media_not_supported',message:'Midia via Termux nao suportada (501). Use o modo local para imagens.'});const t=String(j.text==null?'':j.text);const u='https://wa.me/'+n+(t?'?text='+encodeURIComponent(t):'');execFile('am',['start','-a','android.intent.action.VIEW','-d',u],e=>e?J(500,{ok:false,error:'intent_failed',message:String(e.message||e)}):J(200,{ok:true,phone:n,intent:u}));return}J(404,{ok:false,error:'not_found',message:'Rota: '+q.method+' '+P})})}).listen(3000,'127.0.0.1',()=>console.log('[was-worker] ouvindo em http://127.0.0.1:3000'))\" &"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# dispara o RUN_COMMAND do Termux; se falhar, abre o Termux para o usuario colar
.method private openTermux()V
    .locals 5
    :try_start_0
    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V
    const-string v1, "com.termux"
    const-string v2, "com.termux.app.RunCommandService"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "com.termux.RUN_COMMAND"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "com.termux.RUN_COMMAND_PATH"
    const-string v2, "/data/data/com.termux/files/usr/bin/bash"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/4 v1, 0x2
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v3, "-c"
    aput-object v3, v1, v2
    const/4 v2, 0x1
    const-string v3, "nohup node ~/was-worker/worker.js > ~/was-worker/worker.log 2>&1 &"
    aput-object v3, v1, v2
    const-string v2, "com.termux.RUN_COMMAND_ARGUMENTS"
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "com.termux.RUN_COMMAND_WORKDIR"
    const-string v2, "/data/data/com.termux/files/home"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "com.termux.RUN_COMMAND_BACKGROUND"
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    const-string v0, "Worker iniciado via Termux (RUN_COMMAND). Aguarde ~2s e toque em Testar conexao."
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const-string v2, "com.termux"
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :no_termux
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    const-string v1, "Termux aberto. Cole o comando copiado e pressione Enter."
    const-string v2, "txtTermuxStatus"
    invoke-static {p0, v2, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    goto :open_done
    :no_termux
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Termux nao instalado ou bloqueado (allow-external-apps). Erro literal: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "txtTermuxResult"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->lastResult:Ljava/lang/String;
    :open_done
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    return-void
    :catch_1
    move-exception v0
    return-void
.end method

# virtual methods

# chamado pelo ModTermuxTask na thread de UI com o resultado HTTP literal
.method public showTermuxResult(Ljava/lang/String;)V
    .locals 2
    .param p1    # resultado literal (codigo HTTP + corpo, ou erro de conexao)
    if-nez p1, :have
    const-string p1, "(sem resposta)"
    :have
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->lastResult:Ljava/lang/String;
    const-string v0, "txtTermuxResult"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    # status resumido no topo
    const-string v0, "HTTP 200"
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :not_ok
    const-string v0, "Worker ONLINE e respondendo. Voce ja pode Parear / enviar testes."
    const-string v1, "txtTermuxStatus"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    goto :res_done
    :not_ok
    const-string v0, "Worker OFFLINE ou com erro. Veja o resultado literal abaixo e use o modo local."
    const-string v1, "txtTermuxStatus"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :res_done
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->applyDarkMode(Landroid/content/Context;)V
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "activity_termux_connect"
    const-string v1, "layout"
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->resid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-nez v0, :have_layout
    const-string v0, "Layout da tela Termux nao encontrado (activity_termux_connect)."
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    return-void
    :have_layout
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    # comando de setup
    invoke-direct {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->buildSetupCommand()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->setupCommand:Ljava/lang/String;
    const-string v1, "txtTermuxCmd"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    # status inicial
    const-string v0, "Status: aguardando teste de conexao (http://127.0.0.1:3000)"
    const-string v1, "txtTermuxStatus"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Resultado..."
    const-string v1, "txtTermuxResult"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    # botao copiar comando
    const-string v0, "btnCopyCmd"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$1;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # botao abrir Termux
    const-string v0, "btnOpenTermux"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$2;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$2;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # testar conexao (ping)
    const-string v0, "btnTermuxPing"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$3;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$3;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # parear
    const-string v0, "btnTermuxPair"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$4;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$4;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # status
    const-string v0, "btnTermuxStatus"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$5;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$5;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # enviar teste
    const-string v0, "btnTestSend"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$6;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$6;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # copiar erro/resultado
    const-string v0, "btnCopyError"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$7;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$7;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # switch modo Termux
    const-string v0, "switchTermuxMode"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isTermuxMode(Landroid/content/Context;)Z
    move-result v1
    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$8;
    invoke-direct {v2, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$8;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    invoke-static {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setSwitch(Landroid/app/Activity;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

# getters usados pelos listeners
.method public getSetupCommand()Ljava/lang/String;
    .locals 1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->setupCommand:Ljava/lang/String;
    return-object v0
.end method

.method public getLastResult()Ljava/lang/String;
    .locals 1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->lastResult:Ljava/lang/String;
    return-object v0
.end method

.method public markPaired(Landroid/content/Context;)V
    .locals 2
    const/4 v0, 0x1
    invoke-static {p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setTermuxPaired(Landroid/content/Context;Z)V
    return-void
.end method

.method public openTermuxPublic()V
    .locals 0
    invoke-direct {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->openTermux()V
    return-void
.end method
