---
Title: "Git Use Topic Overview"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git, version_control]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Git Use Topic Overview

## Why This Matters

File management answers where files live. Git answers how a project changes. For writing, code, websites, configuration, scripts, and long-running projects, Git is more reliable than filenames like `final_v2_new`.

## Recommended Practices

- Use Git for projects that need history, rollback, or releases.
- Keep each commit focused on one clear change.
- Run `git status` before committing.
- Write a README for important projects.
- Use version rules when publishing.

## Reading Path

| File | Content |
|------|---------|
| [01-daily-workflow.en.md](01-daily-workflow.en.md) | Daily Git workflow |
| [10-release/00-README.en.md](10-release/00-README.en.md) | Release and version topic |
| [10-release/10-semantic-versioning/00-README.en.md](10-release/10-semantic-versioning/00-README.en.md) | Semantic versioning |

## Not Recommended

- Do not use `final`, `final2`, or `really_final` as version control.
- Do not commit without checking `git status`.
- Do not commit caches, temporary files, build outputs, or private files.
- Do not treat Git as your only backup.

## Example

```bash
git status
git add path/to/file
git commit -m "update computer use guide"
```

## Checklist

- [ ] Does this project need history?
- [ ] Was `git status` checked?
- [ ] Is the commit focused?
- [ ] Are temporary files excluded?
- [ ] Does release work have a version rule?

## Self-Check Questions

- [ ] What kind of file-management problem does Git solve?
- [ ] Why is `final_v2_new` a poor long-term version strategy?
- [ ] Which project types most need Git?

---

## Reading Navigation

Previous: [../06-terminal-and-automation.en.md](../06-terminal-and-automation.en.md)  
Next: [01-daily-workflow.en.md](01-daily-workflow.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

