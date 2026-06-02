---
Title: "Local HTML Reader Notes"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, html_reader]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Local HTML Reader Notes

## What This Directory Is

`00-html/` contains the optional local reading interface for this project. It is useful when you want to read the Markdown handbook continuously with left-side navigation and rendered content on the right.

This directory contains two kinds of files:

| File | Committed to Git | Purpose |
|------|------------------|---------|
| `00-HOME.html` | Yes | Local reader entry page |
| `00-docs-data.js` | No | Generated reading data built from Markdown |

## Why Content May Be Missing After Clone

`00-HOME.html` does not duplicate the Markdown source. It reads `00-docs-data.js` and renders the content in the browser.

`00-docs-data.js` is generated and ignored by `.gitignore`, so it is not included after a fresh clone. This keeps Markdown as the single source of truth.

## How To Read Locally

From the repository root, run:

```bash
node scripts/build-docs-data.mjs
```

Then open:

```text
00-html/00-HOME.html
```

After editing any Markdown file, run `node scripts/build-docs-data.mjs` again, then refresh or reopen the HTML page.

## Common Problems

If the page says the reader data is missing, `00-html/00-docs-data.js` has not been generated yet or was removed.

If the left navigation appears but the document body is empty, first rerun:

```bash
node scripts/build-docs-data.mjs
```

If a document link does not open, run:

```bash
bash scripts/check-docs.sh
```

## Self-Check Questions

- [ ] Which file should be committed to Git: `00-HOME.html` or `00-docs-data.js`?
- [ ] What command should be run before opening the HTML reader after a fresh clone?
- [ ] Why should `00-docs-data.js` be regenerated after Markdown changes?

---

## Reading Navigation

Previous: [index.en.md](../index.en.md)  
Next: [00-HOME.html](00-HOME.html)  
Back: [00-README.en.md](../00-README.en.md)
