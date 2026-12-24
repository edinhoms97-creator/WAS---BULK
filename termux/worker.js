// WAS Bulk Mod — worker Termux (bridge local HTTP, loopback)
// Escuta em http://127.0.0.1:3000 — o app "WAS Bulk Mod" fala com ele via HTTP.
// Sem dependencias externas (apenas modulos nativos do Node).
// Esta e EXATAMENTE a versao embutida no comando copiado pelo app e testada.
//
// Rotas:
//   GET  /health  -> 200 {ok:true, service, paired}
//   GET  /status  -> 200 {ok:true, paired}
//   POST /pair    -> 200 {ok:true, paired:true} | 409 already_paired
//   POST /send    -> 200 {ok:true, phone, intent}
//                    400 invalid_json / invalid_phone
//                    409 not_paired
//                    500 intent_failed  (erro literal do 'am')
//                    501 media_not_supported
//   OPTIONS *     -> 204 com CORS liberado
'use strict';
const H=require('http'),{execFile}=require('child_process');H.createServer((q,s)=>{s.setHeader('Access-Control-Allow-Origin','*');s.setHeader('Access-Control-Allow-Methods','GET,POST,OPTIONS');s.setHeader('Access-Control-Allow-Headers','Content-Type');const J=(c,o)=>{s.writeHead(c,{'Content-Type':'application/json'});s.end(JSON.stringify(o))};if(q.method==='OPTIONS'){s.writeHead(204);return s.end()}let b='';q.on('data',c=>b+=c);q.on('end',()=>{let j={};try{j=b?JSON.parse(b):{}}catch(e){}const P=new URL(q.url,'http://127.0.0.1').pathname;if(P==='/health')return J(200,{ok:true,service:'was-termux-worker',paired:globalThis.p===true});if(P==='/status')return J(200,{ok:true,paired:globalThis.p===true});if(P==='/pair'){if(globalThis.p===true)return J(409,{ok:false,error:'already_paired',message:'Worker ja pareado. Reinicie o worker para parear de novo.'});globalThis.p=true;return J(200,{ok:true,paired:true})}if(P==='/send'){if(globalThis.p!==true)return J(409,{ok:false,error:'not_paired',message:'Toque em Parear no app antes de enviar.'});const n=String(j.phone==null?'':j.phone).replace(/[^0-9]/g,'');if(n.length<10||n.length>15)return J(400,{ok:false,error:'invalid_phone',message:'Numero invalido: '+j.phone});if(j.media)return J(501,{ok:false,error:'media_not_supported',message:'Midia via Termux nao suportada (501). Use o modo local para imagens.'});const t=String(j.text==null?'':j.text);const u='https://wa.me/'+n+(t?'?text='+encodeURIComponent(t):'');execFile('am',['start','-a','android.intent.action.VIEW','-d',u],e=>e?J(500,{ok:false,error:'intent_failed',message:String(e.message||e)}):J(200,{ok:true,phone:n,intent:u}));return}J(404,{ok:false,error:'not_found',message:'Rota: '+q.method+' '+P})})}).listen(3000,'127.0.0.1',()=>console.log('[was-worker] ouvindo em http://127.0.0.1:3000'))
