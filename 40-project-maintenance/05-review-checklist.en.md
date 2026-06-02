---
Title: "Maintenance Review Checklist"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, review, maintenance]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Maintenance Review Checklist

## Why This Matters

Documentation projects often decay through small issues: broken links, disconnected navigation, and inconsistent wording. A lightweight review after each change prevents gradual disorder.

## Recommended Practices

After changes, check:

```text
Correct directory
Root README updates
Topic README updates
Previous/next/back navigation
Stale paths
Duplicate or conflicting wording
99-checklist.zh.md / 99-checklist.en.md updates
index.zh.md / index.en.md updates
00-html/00-HOME.html updates
00-html/00-docs-data.js regeneration
AGENTS.md or Skill updates
```

Useful searches:

```bash
rg "old-directory|old-filename"
rg "TODO|TBD"
rg "上一篇|下一篇|返回"
```

## Not Recommended

- Do not check only new files.
- Do not check body text but ignore navigation.
- Do not rename paths without searching old references.
- Do not accept AI changes without reviewing diff.

## Checklist

- [ ] Was the root README updated?
- [ ] Was the topic README updated?
- [ ] Were `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` updated?
- [ ] If Markdown content changed, was `node scripts/build-docs-data.mjs` run?
- [ ] Is reading navigation complete?
- [ ] Were old paths searched?
- [ ] Was AI output and diff reviewed?
- [ ] Was `AGENTS.md` updated if needed?
- [ ] Is the Codex Skill still aligned with `AGENTS.md`?

## Self-Check Questions

- [ ] What categories should be checked after every documentation change?
- [ ] Why is navigation review as important as body-text review?
- [ ] When should `00-html/00-HOME.html`, `99-checklist.en.md`, `AGENTS.md`, or the project Skill be updated?

---

## Reading Navigation

Previous: [04-team-collaboration.en.md](04-team-collaboration.en.md)  
Next: None  
Back: [../00-README.en.md](../00-README.en.md)
