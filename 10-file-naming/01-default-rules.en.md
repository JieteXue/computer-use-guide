---
Title: "Personal Default File Naming Rules"
Date: 2026-04-03
Updated: 2026-06-02
Tags: [computer_use, file_naming]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Personal Default File Naming Rules

## Why This Matters

Many files do not deserve a fresh naming decision every time. A default rule reduces hesitation and makes long-term files easier to sort, search, and process.

## Recommended Practices

Use by default:

```text
lowercase English + numbers + underscore + hyphen + dot
```

Core principles:

1. Use lowercase by default.
2. Use `_` for local files and scripts.
3. Use `YYYY-MM-DD` for dates.
4. Avoid spaces in long-term saved files.
5. Prefer consistency over perfection.

## File Type Defaults

| Type | Format | Example |
|------|--------|---------|
| Daily notes | `YYYY-MM-DD_description.md` | `2026-06-02_meeting_notes.md` |
| Knowledge notes | `topic_description.md` | `python_decorator_explained.md` |
| Papers | `year_author_topic.pdf` | `2025_smith_machine_learning.pdf` |
| Scans | `YYYY-MM-DD_description.pdf` | `2026-06-02_signed_form.pdf` |
| Scripts | `snake_case.ext` | `backup_script.sh` |
| Data | `YYYY-MM-DD_dataset_description.csv` | `2026-06-02_sales_data.csv` |
| Archives | `description_YYYY-MM-DD.zip` | `project_backup_2026-06-02.zip` |

## Not Recommended

- Do not use spaces as the long-term default separator.
- Do not mix too many language and separator styles in one folder.
- Do not add numeric prefixes without meaning.
- Do not run batch renaming scripts on broad directories.

## Example

```text
2026-06-02_computer_use_notes.md
thesis_main.tex
chapter_introduction.tex
sales_data_cleaned.csv
project_backup_2026-06-02.zip
```

## Checklist

- [ ] Does the date use `YYYY-MM-DD`?
- [ ] Do similar files use the same format?
- [ ] Does the name explain the content?
- [ ] Are spaces and special characters avoided?
- [ ] Should batch renaming follow [04-batch-renaming.en.md](04-batch-renaming.en.md)?

## Self-Check Questions

- [ ] Why do the default rules prefer lowercase, dates, and underscores?
- [ ] How do Markdown, PDF, scripts, and data files differ in naming needs?
- [ ] When can book titles, personal names, or proper nouns keep their original form?

---

## Reading Navigation

Previous: [00-README.en.md](00-README.en.md)  
Next: [02-scenario-guide.en.md](02-scenario-guide.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

