---
Title: "Structure and Navigation"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, navigation, maintenance]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Structure and Navigation

## Why This Matters

This project has many Markdown files. Stable structure and navigation keep it readable from the overview and continuously through previous/next links.

## Recommended Practices

```text
README.md: GitHub default entry, symlinked to 00-README.en.md
Root: general main guide, with `.zh.md` and `.en.md` language mirrors
10-file-naming/: file naming topic
20-git-use/: Git and version management
30-ai-use/: AI use
40-project-maintenance/: project maintenance
00-html/: local HTML reader and generated data
```

For new topics:

- Use numbered dash-case folders.
- Start with `00-README.zh.md` and `00-README.en.md`.
- Use numbered dash-case filenames with language suffixes, such as `01-topic.zh.md` and `01-topic.en.md`.
- Keep the root `README.md` symlink so GitHub shows the repository landing page.
- Update root `00-README.zh.md`.
- Update the pinned entry page `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` when the reading path or topic list changes.
- Keep reference-only material out of the main reading chain unless needed.

## Not Recommended

- Do not add isolated Markdown files.
- Do not mix underscores and dashes in directory names.
- Do not rename paths without updating links.
- Do not leave topic README files without reading paths.

## Checklist

- [ ] Does the new folder use numbered dash-case?
- [ ] Does the topic have both Chinese and English README files?
- [ ] Was the root overview updated?
- [ ] Were `00-html/00-HOME.html`, `index.zh.md`, and `index.en.md` updated?
- [ ] Are previous, next, and back links correct?
- [ ] Were old paths searched?

## Self-Check Questions

- [ ] What naming and README rules should a new topic folder follow?
- [ ] Why do Chinese and English files both need explicit `.zh.md` / `.en.md` suffixes?
- [ ] Why search for stale paths after renaming?

---

## Reading Navigation

Previous: [01-writing-style.en.md](01-writing-style.en.md)  
Next: [03-ai-maintenance-skill.en.md](03-ai-maintenance-skill.en.md)  
Back: [../00-README.en.md](../00-README.en.md)
