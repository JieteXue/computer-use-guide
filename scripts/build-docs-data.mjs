#!/usr/bin/env node

import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const root = process.cwd();
const skipDirs = new Set(['.git', '.codex', 'scripts', '00-html']);
const docs = {};

function walk(dir) {
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    if (entry.isDirectory()) {
      if (!skipDirs.has(entry.name)) {
        walk(join(dir, entry.name));
      }
      continue;
    }

    if (!entry.name.endsWith('.md')) {
      continue;
    }

    const abs = join(dir, entry.name);
    const rel = abs.slice(root.length + 1);
    docs[rel] = readFileSync(abs, 'utf8');
  }
}

walk(root);

writeFileSync(
  join(root, '00-html', '00-docs-data.js'),
  `window.COMPUTER_USE_DOCS = ${JSON.stringify(docs, null, 2)};\n`,
  'utf8'
);
