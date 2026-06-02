---
Title: "File Naming Topic Overview"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming]
Author: "Jiete XUE"
Status: draft
Language: en
---

# File Naming Topic Overview

## Why This Matters

File naming is one of the most basic layers of computer use. Clear names make files easier to find, share, archive, and process automatically. Messy names make terminal work, cross-platform sync, and web links harder.

This topic does not aim for one absolute naming rule. The core idea is: naming serves convenience. Still, stable defaults reduce long-term friction.

## Recommended Practices

- Use lowercase letters, numbers, underscores, hyphens, and dots by default.
- Keep one naming style inside one folder.
- Put sortable dates first with `YYYY-MM-DD`.
- Use underscores for local scripts, code, and data files.
- Use hyphens for web and public download resources.
- Chinese, spaces, and natural language are acceptable for personal local GUI-only files, but not ideal for terminal, scripts, URLs, or cross-platform sharing.

## Not Recommended

- Do not use spaces, `&`, `#`, `?`, `*`, `$`, and similar characters in long-term default names.
- Do not mix multiple styles in one folder.
- Do not use vague words like `final`, `new`, or `v2` for long-term version control.
- Do not batch rename without preview and backup.

## Reading Path

| File | Content |
|------|---------|
| [01-default-rules.en.md](01-default-rules.en.md) | Personal default naming rules |
| [02-scenario-guide.en.md](02-scenario-guide.en.md) | Naming choices by scenario |
| [03-special-characters.en.md](03-special-characters.en.md) | Special characters and escaping |
| [04-batch-renaming.en.md](04-batch-renaming.en.md) | Batch renaming workflow |
| [10-web-link.en.md](10-web-link.en.md) | External reference links |
| [90-downloaded/README-file-name-convention.md](90-downloaded/README-file-name-convention.md) | Downloaded web naming reference |

## Example

```text
General file: YYYY-MM-DD_description.ext
Project file: project_name_description.ext
Code/script: snake_case.ext
Web resource: kebab-case.ext
Temporary file: tmp_description.ext
Archive: description_YYYY-MM-DD.zip
```

## Checklist

- [ ] Does the file need long-term storage?
- [ ] Does the name explain the content?
- [ ] Does the name fit the use case?
- [ ] Is the style consistent inside the folder?
- [ ] Was batch renaming previewed and backed up?

## Self-Check Questions

- [ ] What is the core goal of file naming?
- [ ] Why do local script files and web resources prefer different separators?
- [ ] Why preview and back up before batch renaming?

---

## Reading Navigation

Previous: [../02-file-and-folder-management.en.md](../02-file-and-folder-management.en.md)  
Next: [01-default-rules.en.md](01-default-rules.en.md)  
Back: [../00-README.en.md](../00-README.en.md)
