# Source chunks

The large JavaScript, stylesheet and Rust entrypoint are stored as deterministic gzip/base64 parts in this directory tree to keep individual Git object writes small. The repository build restores the original files byte-for-byte with:

```bash
node scripts/restore-source.mjs
```

Do not edit the `.b64` payloads manually. Edit the reconstructed source files, then regenerate the corresponding gzip/base64 chunks using gzip with timestamp metadata disabled (`gzip -n -9`).
