---
Title: "AI Project Maintenance Guide"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, maintenance]
Author: "Jiete XUE"
Status: draft
Language: en
---

# AI Project Maintenance Guide

This file is the project-level guide for any AI assistant or team member maintaining this computer use guide. It is intentionally placed at the project root so it is visible and portable across tools.

## Project Purpose

This project is a Chinese personal computer use guide. It should stay practical, continuous to read, and easy to maintain. It is not a general encyclopedia, product review site, or tool catalog.

## Writing Style

- Write in Chinese unless the existing file is explicitly English.
- Use suggestion-oriented language, not strict rules, except for safety and irreversible operations.
- Prefer concrete actions, examples, paths, commands, and checklists over abstract advice.
- Keep documents concise and directly useful.
- Do not add unverified external facts or tool recommendations.

## Standard Page Structure

Most guide pages should use:

```text
这件事为什么重要
推荐做法
不推荐做法
示例
检查清单
阅读导航
```

Bottom navigation should use:

```text
---

## 阅读导航

上一篇：link to previous page
下一篇：link to next page
返回：link to parent overview
```

## Directory Rules

- `README.md` is a root symlink to `00-README.en.md` so GitHub has a standard repository landing page.
- Root files are the main reading path and use explicit language suffixes: `00-README.zh.md` / `00-README.en.md`, `01-...zh.md` / `01-...en.md`, through `99-checklist.zh.md` / `99-checklist.en.md`.
- Topic folders use numbered dash-case names, such as `10-file-naming/`, `20-git-use/`, `30-ai-use/`, `40-project-maintenance/`.
- Every topic folder starts with `00-README.zh.md` and should have a matching `00-README.en.md`.
- Topic subpages use numbered dash-case filenames with language suffixes, such as `01-topic.zh.md` and `01-topic.en.md`.
- Reference-only material should not be forced into the main reading chain unless it is meant to be read continuously.

## Maintenance Workflow

When adding or restructuring content:

1. Decide whether the change belongs in the root guide or a topic folder.
2. Add or update the topic README and reading path.
3. Update the root `00-README.zh.md` topic table if a topic or important page is added.
4. Update related cross-references in existing pages.
5. Update `99-checklist.zh.md` and `99-checklist.en.md` when the change adds a recurring maintenance concern.
6. Add or fix reading navigation.
7. Update `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` when the reading path, topic list, quick entries, or maintenance entries change.
8. Keep the static `00-html/00-HOME.html` bilingual, pinned by filename, offline-friendly, and able to render Markdown through the generated `00-html/00-docs-data.js`.
9. Keep `00-html/00-HOME.html` as a two-pane reader: navigation on the left, current Markdown document on the right. Do not append document reading below the landing content.
10. The HTML left navigation should list topic child pages, not only topic README pages. Keep it compact: section title, collapsible category, page links, and a filter input.
11. Keep each page's bottom reading navigation parseable as `Previous/Next/Back` or `上一篇/下一篇/返回`; the HTML reader turns it into clearer bottom navigation buttons.
12. After changing Markdown content, run `node scripts/build-docs-data.mjs` so the HTML reader has current content.
13. Search for stale paths and inconsistent wording with `rg`.

## Safety Boundaries

- Do not delete, move, or rename user files broadly without explicit request and verification.
- Do not run destructive commands as part of documentation maintenance.
- For terminal-related content, prefer dry-run, backup, and small-scope testing guidance.
- Treat AI-generated content as a draft requiring human review.
- Do not include passwords, API keys, private records, or other sensitive data in guide examples.

## Verification

Before finishing a documentation change, check:

```bash
bash scripts/check-docs.sh
```

Also verify that links changed by renames use the current dash-case paths.

For the static entry page, verify that `00-html/00-HOME.html` still links to existing `.zh.md` and `.en.md` files after any navigation change.

After updating Markdown content, regenerate the embedded reader data:

```bash
node scripts/build-docs-data.mjs
```
