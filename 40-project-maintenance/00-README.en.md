---
Title: "Project Maintenance Topic Overview"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, project_maintenance]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Project Maintenance Topic Overview

## Why This Matters

This project is now a continuous computer use guide, not a few scattered notes. Future maintenance by yourself, a team, or AI needs stable rules: writing style, directory naming, navigation, checks, and review.

## Recommended Practices

- Decide whether new content belongs in the root guide or a topic folder.
- Keep the standard page structure.
- Use numbered dash-case folders, such as `40-project-maintenance/`.
- Search for stale paths after renaming files or folders.
- Update the pinned entry page `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` when the main path, topic modules, or maintenance entries change.
- Keep `00-html/00-HOME.html` as a left-navigation, right-reader layout. Do not append Markdown reading content below the page.
- The left navigation in `00-html/00-HOME.html` should list topic child pages while staying compact: collapsible topics, current topic expanded, and a filter input.
- Keep bottom reading navigation parseable as `Previous / Next / Back`; the HTML reader turns it into clearer page navigation buttons.
- After changing Markdown body content, run `node scripts/build-docs-data.mjs` so the `00-html/00-HOME.html` reader stays current.
- Ask AI to read [../AGENTS.md](../AGENTS.md) before maintaining this project.

## Not Recommended

- Do not turn temporary thoughts into strong rules.
- Do not add a page without updating overview and navigation.
- Do not duplicate the same complete content across documents.
- Do not let AI rewrite broadly without project context.
- Do not rename paths without checking links.

## Reading Path

| File | Content |
|------|---------|
| [01-writing-style.en.md](01-writing-style.en.md) | Writing style |
| [02-navigation-and-structure.en.md](02-navigation-and-structure.en.md) | Structure and navigation |
| [03-ai-maintenance-skill.en.md](03-ai-maintenance-skill.en.md) | Project-level AI guide and Skill |
| [04-team-collaboration.en.md](04-team-collaboration.en.md) | Team collaboration |
| [05-review-checklist.en.md](05-review-checklist.en.md) | Maintenance review checklist |

## Checklist

- [ ] Is new content in the right layer?
- [ ] Was the root overview updated?
- [ ] Is reading navigation maintained?
- [ ] Were `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` updated if needed?
- [ ] Was `00-html/00-docs-data.js` regenerated if Markdown content changed?
- [ ] Are duplicates and conflicts avoided?
- [ ] Did AI read `AGENTS.md` or the project Skill?

## Self-Check Questions

- [ ] Why does this project need a maintenance topic?
- [ ] What must be updated when adding a new topic?
- [ ] What should AI read before maintaining this project?

---

## Reading Navigation

Previous: [../30-ai-use/06-verification-and-privacy.en.md](../30-ai-use/06-verification-and-privacy.en.md)  
Next: [01-writing-style.en.md](01-writing-style.en.md)  
Back: [../00-README.en.md](../00-README.en.md)
