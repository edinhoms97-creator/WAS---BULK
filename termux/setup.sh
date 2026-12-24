#!/data/data/com.termux/files/usr/bin/bash
# WAS Bulk Mod — setup do worker Termux (bridge local 127.0.0.1:3000).
# Cole este script no Termux, ou use o botao "Copiar comando" do app (comando unico).
# Idempotente: pode rodar de novo para reiniciar o worker.
#
# Observacao: o Termux precisa do allow-external-apps=true para o app poder
# disparar RUN_COMMAND (o comando abaixo ja garante isso).

set -u

echo "[1/4] Verificando Node.js..."
if ! command -v node >/dev/null 2>&1; then
  echo "      Instalando nodejs..."
  pkg install -y nodejs
fi
node --version

echo "[2/4] Permitindo apps externos (allow-external-apps)..."
mkdir -p ~/.termux ~/was-worker
touch ~/.termux/termux.properties
sed -i '/^[[:space:]]*allow-external-apps[[:space:]]*=/d' ~/.termux/termux.properties
printf 'allow-external-apps=true\n' >> ~/.termux/termux.properties
termux-reload-settings
grep -n "allow-external-apps" ~/.termux/termux.properties

echo "[3/4] Gravando o worker..."
cat > ~/was-worker/worker.js <<'WAS_WORKER_EOF'
const H=require('http'),{execFile}=require('child_process');H.createServer((q,s)=>{s.setHeader('Access-Control-Allow-Origin','*');s.setHeader('Access-Control-Allow-Methods','GET,POST,OPTIONS');s.setHeader('Access-Control-Allow-Headers','Content-Type');const J=(c,o)=>{s.writeHead(c,{'Content-Type':'application/json'});s.end(JSON.stringify(o))};if(q.method==='OPTIONS'){s.writeHead(204);return s.end()}let b='';q.on('data',c=>b+=c);q.on('end',()=>{let j={};try{j=b?JSON.parse(b):{}}catch(e){}const P=new URL(q.url,'http://127.0.0.1').pathname;if(P==='/health')return J(200,{ok:true,service:'was-termux-worker',paired:globalThis.p===true});if(P==='/status')return J(200,{ok:true,paired:globalThis.p===true});if(P==='/pair'){if(globalThis.p===true)return J(409,{ok:false,error:'already_paired',message:'Worker ja pareado. Reinicie o worker para parear de novo.'});globalThis.p=true;return J(200,{ok:true,paired:true})}if(P==='/send'){if(globalThis.p!==true)return J(409,{ok:false,error:'not_paired',message:'Toque em Parear no app antes de enviar.'});const n=String(j.phone==null?'':j.phone).replace(/[^0-9]/g,'');if(n.length<10||n.length>15)return J(400,{ok:false,error:'invalid_phone',message:'Numero invalido: '+j.phone});if(j.media)return J(501,{ok:false,error:'media_not_supported',message:'Midia via Termux nao suportada (501). Use o modo local para imagens.'});const t=String(j.text==null?'':j.text);const u='https://wa.me/'+n+(t?'?text='+encodeURIComponent(t):'');execFile('am',['start','-a','android.intent.action.VIEW','-d',u],e=>e?J(500,{ok:false,error:'intent_failed',message:String(e.message||e)}):J(200,{ok:true,phone:n,intent:u}));return}J(404,{ok:false,error:'not_found',message:'Rota: '+q.method+' '+P})})}).listen(3000,'127.0.0.1',()=>console.log('[was-worker] ouvindo em http://127.0.0.1:3000'))
WAS_WORKER_EOF
echo "      worker gravado em ~/was-worker/worker.js"

echo "[4/4] Reiniciando o worker..."
pkill -f "was-worker/worker.js" 2>/dev/null || true
sleep 1
nohup node ~/was-worker/worker.js > ~/was-worker/worker.log 2>&1 &
sleep 1

echo
echo "Testando: curl -s http://127.0.0.1:3000/health"
if command -v curl >/dev/null 2>&1; then
  curl -s http://127.0.0.1:3000/health; echo
else
  node -e "require('http').get('http://127.0.0.1:3000/health',r=>{let d='';r.on('data',c=>d+=c);r.on('end',()=>console.log(d))});"
fi
echo
echo "Pronto! Volte ao WAS Bulk Mod e toque em [Testar conexao] e depois [Parear]."
echo "Log do worker: ~/was-worker/worker.log"
