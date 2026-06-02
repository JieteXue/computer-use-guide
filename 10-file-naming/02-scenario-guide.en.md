---
Title: "File Naming by Scenario"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming]
Author: "Jiete XUE"
Status: draft
Language: en
---

# File Naming by Scenario

## Why This Matters

There is no one best filename style for every situation. Personal documents, terminal scripts, web resources, cross-platform sharing, and temporary drafts face different risks.

## Recommended Practices

| Scenario | Recommended Style | Example |
|----------|-------------------|---------|
| Personal local documents | Natural language is acceptable | `2026 Personal Summary.docx` |
| Long-term archives | Date + description | `2026-06-02_tax_document.pdf` |
| Terminal and scripts | Lowercase + underscore | `run_analysis.py` |
| Code projects | Follow language and project convention | `user_profile.py`, `userProfile.ts` |
| Web resources | Lowercase + hyphen | `getting-started-guide.html` |
| Cross-platform sharing | Letters, numbers, `_`, `-`, `.` | `annual_report_2026_v03.pdf` |
| Temporary drafts | `tmp_` or `draft_` prefix | `draft_email.md` |

## Separator Choice

| Separator | Benefit | Risk | Best For |
|-----------|---------|------|----------|
| Space | Natural reading | Needs escaping; URL becomes `%20` | Personal GUI-only files |
| `_` | Terminal and code friendly | Harder to see in underlined links | Local files, scripts, data |
| `-` | URL friendly | Not valid in some identifiers | Web and public resources |

Default: use `_` for local long-term files and `-` for web resources.

## Not Recommended

- Do not force web naming rules onto every personal file.
- Do not use Finder-friendly spaces directly for scripts or URLs.
- Do not use Chinese names for files that need broad cross-platform sharing unless the context supports it.
- Do not use `v2`, `final`, or `new` as a replacement for dates, versions, or Git.

## Example

```text
Personal local: Python Programming Notes.pdf
Archive: 2026-06-02_python_programming_notes.pdf
Web download: python-programming-guide.pdf
Script processing: python_programming_guide.pdf
```

## Checklist

- [ ] Will this file be processed by terminal or scripts?
- [ ] Will this file appear in a URL?
- [ ] Will it be shared with Windows/Linux users?
- [ ] Is it only for personal local use?
- [ ] Is the style consistent in the folder?

## Self-Check Questions

- [ ] When should you use spaces, underscores, or hyphens?
- [ ] Why are hyphens better for web resources while underscores are better for local scripts?
- [ ] When are Chinese filenames acceptable, and when should they be avoided?

---

## Reading Navigation

Previous: [01-default-rules.en.md](01-default-rules.en.md)  
Next: [03-special-characters.en.md](03-special-characters.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

