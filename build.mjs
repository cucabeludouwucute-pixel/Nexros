import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.dirname(fileURLToPath(import.meta.url));
const dist = path.join(root, 'dist');
fs.rmSync(dist, { recursive: true, force: true });
fs.mkdirSync(dist, { recursive: true });
for (const item of ['index.html', 'src', 'public']) {
  const from = path.join(root, item);
  const to = path.join(dist, item === 'public' ? '.' : item);
  fs.cpSync(from, to, { recursive: true });
}
console.log('Nexros static build written to dist/');
