import http from 'node:http';
import path from 'node:path';
import fs from 'node:fs';
import { fileURLToPath } from 'node:url';

const root = path.dirname(fileURLToPath(import.meta.url));
const useDist = process.argv.includes('--dist');
const webRoot = path.join(root, useDist ? 'dist' : '.');
const mime = {
  '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8', '.json': 'application/json; charset=utf-8',
  '.webmanifest': 'application/manifest+json', '.svg': 'image/svg+xml',
  '.mp4': 'video/mp4', '.png': 'image/png', '.ico': 'image/x-icon'
};

const server = http.createServer((req, res) => {
  let pathname;
  try { pathname = decodeURIComponent(new URL(req.url, 'http://localhost').pathname); }
  catch { res.writeHead(400).end('Bad request'); return; }
  const safePath = path.normalize(pathname).replace(/^([.][.][/\\])+/, '').replace(/^[/\\]+/, '');
  let filePath = path.join(webRoot, safePath || 'index.html');
  if (!filePath.startsWith(webRoot)) { res.writeHead(403).end('Forbidden'); return; }
  if (!fs.existsSync(filePath) && !useDist) filePath = path.join(webRoot, 'public', safePath);
  if (!fs.existsSync(filePath) || fs.statSync(filePath).isDirectory()) {
    if (!path.extname(pathname)) filePath = path.join(webRoot, 'index.html');
    else { res.writeHead(404).end('Not found'); return; }
  }
  const ext = path.extname(filePath).toLowerCase();
  res.writeHead(200, { 'Content-Type': mime[ext] || 'application/octet-stream', 'Cache-Control': ext === '.mp4' ? 'public, max-age=86400' : 'no-cache' });
  fs.createReadStream(filePath).pipe(res);
});

const port = Number(process.env.PORT || (useDist ? 4173 : 5173));
server.listen(port, '127.0.0.1', () => {
  console.log(`Nexros ${useDist ? 'preview' : 'dev'}: http://localhost:${port}`);
});
