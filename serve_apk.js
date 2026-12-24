// Servidor HTTP minimo para baixar o APK gerado nesta sessao.
// Serve apenas o arquivo do APK (e uma pagina de indice), nada mais.
const http = require('http');
const fs = require('fs');
const path = require('path');

const FILE = path.join(__dirname, 'WAS-Bulk-Mod-v88.05.apk');
const NAME = 'WAS-Bulk-Mod-v88.05.apk';
const PORT = process.env.PORT || 8080;

let stat = null;
try { stat = fs.statSync(FILE); } catch (e) { console.error('APK nao encontrado:', FILE); }

const server = http.createServer((req, res) => {
  const url = (req.url || '/').split('?')[0];

  if (!stat) {
    res.writeHead(500, { 'Content-Type': 'text/plain; charset=utf-8' });
    return res.end('APK nao encontrado no workspace.');
  }

  if (url === '/' || url === '/index.html') {
    const mb = (stat.size / 1048576).toFixed(1);
    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
    return res.end(
      '<!doctype html><meta charset="utf-8">' +
      '<meta name="viewport" content="width=device-width,initial-scale=1">' +
      '<title>WAS Bulk Mod</title>' +
      '<body style="font-family:system-ui,sans-serif;max-width:640px;margin:40px auto;padding:0 16px;line-height:1.6">' +
      '<h2>WAS Bulk Mod v88.05</h2>' +
      '<p>Clone paralelo do Bulk Sender for Marketing v88.05<br>' +
      '<code>com.bulksender.mod.pro</code> &middot; rotulo <b>WAS Bulk Mod</b></p>' +
      '<p><a href="/' + NAME + '" download style="display:inline-block;background:#075e54;color:#fff;' +
      'padding:14px 22px;border-radius:8px;text-decoration:none;font-weight:600">' +
      'Baixar APK (' + mb + ' MB)</a></p>' +
      '<p style="color:#666;font-size:14px">Assinado (jarsigner v1) e verificado. ' +
      'Instala em paralelo com o app original, sem conflito de package name.</p>' +
      '</body>'
    );
  }

  if (url === '/' + NAME) {
    res.writeHead(200, {
      'Content-Type': 'application/vnd.android.package-archive',
      'Content-Length': stat.size,
      'Content-Disposition': 'attachment; filename="' + NAME + '"',
      'Cache-Control': 'no-store'
    });
    return fs.createReadStream(FILE).pipe(res);
  }

  res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
  res.end('404');
});

server.listen(PORT, '0.0.0.0', () => {
  console.log('Servindo ' + NAME + ' em http://0.0.0.0:' + PORT);
});
