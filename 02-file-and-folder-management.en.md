---
Title: "File and Folder Management"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, files, folders]
Author: "Jiete XUE"
Status: draft
Language: en
---

# File and Folder Management

## Why This Matters

File management usually becomes messy because there are too many entry points, unstable names, and unclear folder meanings. A useful system should help future you understand what a file is, where it belongs, whether it should be kept, and whether it can be safely removed.

## Recommended Practices

Use a small set of stable top-level folders:

```text
00_inbox
10_projects
20_notes
30_resources
40_work
50_personal
90_archive
99_review_delete
```

Separate projects, resources, notes, and archives:

- Projects are things you are producing.
- Resources are external materials.
- Notes are your own processed understanding.
- Archives are inactive but still useful records.

For complex folders, use a `raw + wiki` pattern:

```text
project_name/
  raw/
  wiki/
```

| Folder | Purpose |
|--------|---------|
| `raw/` | Original materials; avoid renaming, deleting, or reorganizing too early |
| `wiki/` | Processed explanations, indexes, summaries, decisions, and navigation |

`raw/` preserves source material: downloaded PDFs, screenshots, old versions, received archives, data, and exports. `wiki/` explains what those files are and how to use them.

Example `wiki/` files:

```text
00-index.md
01-summary.md
02-file-map.md
03-decisions.md
04-next-actions.md
```

For detailed file naming rules, see [10-file-naming/00-README.en.md](10-file-naming/00-README.en.md).

Treat Desktop, Downloads, and Screenshots as temporary areas. Clean them regularly.

For messy projects, ask AI to generate a local `index.html` before moving or deleting files. See [30-ai-use/03-ai-for-file-and-project-organization.en.md](30-ai-use/03-ai-for-file-and-project-organization.en.md).

If using `raw + wiki`, ask AI to read the structure of `raw/` and write explanations into `wiki/`, rather than modifying original files.

## Not Recommended

- Do not use Desktop as long-term storage.
- Do not mix project files, external resources, and personal notes at the same level.
- Do not mix multiple naming styles in one folder.
- Do not put every file into one generic “resources” folder.
- Do not add meaningless numeric prefixes just for sorting.

## Example

```text
10_projects/2026_spring_quantum_mechanics/
20_notes/quantum_mechanics/
30_resources/physics_books/
90_archive/2025_finished_courses/
```

For a messy folder:

```text
1. Keep the original structure
2. Ask AI to read the structure
3. Generate index.html
4. Review entry files, duplicates, and archive candidates
5. Reorganize in batches
```

For a complex research folder:

```text
10_projects/literature_review/
10_projects/literature_review/raw/
10_projects/literature_review/wiki/
10_projects/literature_review/wiki/00-index.md
10_projects/literature_review/wiki/01-paper-summary.md
10_projects/literature_review/wiki/02-reading-plan.md
```

## Checklist

- [ ] Do new files enter a clear location?
- [ ] Is Desktop only for current work?
- [ ] Are Downloads cleaned weekly?
- [ ] Are projects, resources, notes, and archives separated?
- [ ] Are complex projects split into `raw/` source materials and `wiki/` explanations?
- [ ] Is naming consistent inside each folder?
- [ ] Are messy projects indexed before batch moving or deleting?

## Self-Check Questions

- [ ] What belongs in projects, resources, notes, and archives?
- [ ] What is the difference between `raw/` and `wiki/`, and why should `raw/` stay mostly unchanged?
- [ ] Why should a messy project get an `index.html` before batch cleanup?

---

## Reading Navigation

Previous: [01-basic-principles.en.md](01-basic-principles.en.md)  
Next: [03-backup-and-sync.en.md](03-backup-and-sync.en.md)  
Back: [00-README.en.md](00-README.en.md)
