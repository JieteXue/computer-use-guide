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

**The Release offline package is the main entry point for ordinary readers.** If you only want to read the guide, download `computer-use-guide-html.zip` from Releases instead of cloning the repository.

This directory contains two kinds of files:

| File | Committed to Git | Purpose |
|------|------------------|---------|
| `00-HOME.html` | Yes | Local reader entry page |
| `00-docs-data.js` | No | Generated reading data built from Markdown |

## Two Use Cases

| Priority | Case | What you have | How to open it | Command line needed |
|----------|------|---------------|----------------|---------------------|
| Recommended | Release offline reading | `computer-use-guide-html.zip` | Unzip it and open `00-HOME.html` | No |
| Maintainer | Repository maintenance | Full cloned repository | Generate `00-docs-data.js`, then open `00-HOME.html` | Yes |

The Release offline package already includes `00-docs-data.js`, so ordinary readers can open the HTML directly. The full repository does not commit this generated file, so maintainers generate it locally.

## Why Content May Be Missing After Clone

`00-HOME.html` does not duplicate the Markdown source. It reads `00-docs-data.js` and renders the content in the browser.

`00-docs-data.js` is generated and ignored by `.gitignore`, so it is not included after a fresh clone. This keeps Markdown as the single source of truth.

## What Release Downloaders Should Do

If you only downloaded `computer-use-guide-html.zip` from GitHub Releases:

1. Unzip it.
2. Open the extracted folder.
3. Double-click `00-HOME.html`.

Do not run `node scripts/build-docs-data.mjs`, because the Release package does not include the `scripts/` directory and does not need data regeneration.

Internal chapter links work inside the HTML reader. Links to Markdown source files, scripts, or maintenance notes open the GitHub repository because those files are not included in the offline package.

## What Maintainers Should Do

From the repository root, run:

```bash
node scripts/build-docs-data.mjs
```

Then open:

```text
00-html/00-HOME.html
```

After editing any Markdown file, run `node scripts/build-docs-data.mjs` again, then refresh or reopen the HTML page.

## What Release Publishers Should Do

To publish an offline package for non-technical readers, run this from the repository root:

```bash
bash scripts/build-release-html.sh
```

The script creates:

```text
dist/computer-use-guide-html.zip
```

Upload that zip to the GitHub Release. Do not upload only `00-HOME.html`, because it needs the matching `00-docs-data.js` to display content.

The Release package only includes files required by the reader, not the whole repository. This keeps the reader workflow clear: unzip, open `00-HOME.html`, and start reading.

## Common Problems

If you downloaded the Release offline package and some source links do not open locally, first check whether they point to Markdown or scripts in the repository. The offline package only contains the HTML and JS needed for reading, not the whole source tree.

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
- [ ] If you only downloaded the Release offline package, why is no generation command needed?
- [ ] When publishing a Release, why should you not upload only `00-HOME.html`?
- [ ] Why should `00-docs-data.js` be regenerated after Markdown changes?

---

## Reading Navigation

Previous: [index.en.md](../index.en.md)  
Next: [00-HOME.html](00-HOME.html)  
Back: [00-README.en.md](../00-README.en.md)
