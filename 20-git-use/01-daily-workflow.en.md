---
Title: "Git Daily Workflow"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Git Daily Workflow

## Why This Matters

Git makes changes traceable and recoverable. For long-term projects, it is more reliable than managing versions through filenames.

## Recommended Practices

Basic workflow:

```bash
git status
git add path/to/file
git commit -m "describe the change"
```

Good commit moments:

- A small feature is finished.
- A related group of documents is updated.
- A clear bug is fixed.
- Before and after batch reorganization.
- Before release or delivery.

## Not Recommended

- Do not mix many unrelated changes in one commit.
- Do not commit caches, temporary files, exported files, or private files.
- Do not run `git add .` without checking what changed.
- Do not treat Git as your only backup.

## Example

```bash
git status
git add 00-README.zh.md 10-file-naming/00-README.zh.md
git commit -m "organize computer use guide structure"
```

## Checklist

- [ ] Was `git status` run before committing?
- [ ] Does the commit have one clear theme?
- [ ] Are temporary files excluded?
- [ ] Is the commit message understandable?
- [ ] Is there backup beyond Git?

## Self-Check Questions

- [ ] Why check `git status` before committing?
- [ ] What scope should a good commit contain?
- [ ] Why is unchecked `git add .` risky?

---

## Reading Navigation

Previous: [00-README.en.md](00-README.en.md)  
Next: [10-release/00-README.en.md](10-release/00-README.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

