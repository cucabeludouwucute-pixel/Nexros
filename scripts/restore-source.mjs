import { mkdir, readdir, readFile, writeFile } from 'node:fs/promises';
import { gunzipSync } from 'node:zlib';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');

const sources = [
  ['source-parts/main-js', 'src/main.js'],
  ['source-parts/style-css', 'src/style.css'],
  ['source-parts/tauri-main-rs', 'src-tauri/src/main.rs'],
];

for (const [partsDir, output] of sources) {
  const directory = path.join(root, partsDir);
  const names = (await readdir(directory))
    .filter((name) => /^\d{2}\.b64$/.test(name))
    .sort();

  if (names.length === 0) {
    throw new Error(`No source chunks found in ${partsDir}`);
  }

  const encoded = (await Promise.all(
    names.map((name) => readFile(path.join(directory, name), 'utf8')),
  )).join('');

  const data = gunzipSync(Buffer.from(encoded, 'base64'));
  const destination = path.join(root, output);
  await mkdir(path.dirname(destination), { recursive: true });
  await writeFile(destination, data);
  console.log(`Restored ${output} (${data.length} bytes)`);
}
