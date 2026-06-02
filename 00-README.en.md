---
Title: "Computer Use Guide and Summary"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, guide]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Computer Use Guide and Summary

## What This Repository Is

This repository is a bilingual personal computer use guide. It documents practical habits for file organization, backups, software maintenance, account security, terminal safety, Git usage, AI-assisted work, and long-term project maintenance.

It is meant to be read as a handbook, not as a software package. The Markdown files are the source of truth; the HTML reader is an optional local reading interface.

## Start Here

**Most readers should start with the Release offline package.** It is the main entry point for ordinary readers: download, unzip, and open `00-HOME.html`. No Git, Node.js, or command line is required.

Only clone the full repository if you want to edit, translate, maintain, or republish the guide.

| Priority | Who you are | Recommended entry | What to do |
|----------|-------------|-------------------|------------|
| Recommended | You only want to read the guide | `computer-use-guide-html.zip` from Releases | Unzip it and open `00-HOME.html` |
| Optional | You only want a quick preview | README and Markdown links on GitHub | Click and read |
| Maintainer | You want to edit, translate, or publish a new version | Clone the full repository | Edit Markdown, generate HTML data, run checks |

## If You Only Want To Read

When reading on GitHub, start with this file, then continue through the reading path below. GitHub renders the Markdown directly.

If you downloaded `computer-use-guide-html.zip` from Releases, unzip it and open `00-HOME.html` inside the folder. The package already includes `00-docs-data.js`, so no command is required. This is the recommended workflow for ordinary readers.

The offline Release package only guarantees that internal HTML reader navigation works. Links to Markdown source files, scripts, or maintenance files open the GitHub repository instead of local files.

## If You Want To Maintain It

If you cloned the full repository and want a local two-pane reading interface, use [00-html/00-HOME.html](00-html/00-HOME.html). The HTML file is committed to Git, but the file it reads, `00-html/00-docs-data.js`, is generated locally and is usually absent after a fresh clone.

Maintainer local use steps:

1. From the repository root, run:

```bash
node scripts/build-docs-data.mjs
```

2. Then open [00-html/00-HOME.html](00-html/00-HOME.html).

Run the generation command again after Markdown changes. See [00-html/README.en.md](00-html/README.en.md) for details.

## Repository Map

| Path | Purpose |
|------|---------|
| [00-README.en.md](00-README.en.md) / [00-README.zh.md](00-README.zh.md) | Main project overview |
| [index.en.md](index.en.md) / [index.zh.md](index.zh.md) | Full bilingual reading index |
| `01-...` to `06-...` | Main handbook chapters |
| [99-checklist.en.md](99-checklist.en.md) / [99-checklist.zh.md](99-checklist.zh.md) | Recurring review checklist |
| [10-file-naming/](10-file-naming/00-README.en.md) | File naming topic |
| [20-git-use/](20-git-use/00-README.en.md) | Git and release topic |
| [30-ai-use/](30-ai-use/00-README.en.md) | AI usage topic |
| [40-project-maintenance/](40-project-maintenance/00-README.en.md) | Project maintenance topic |
| [00-html/](00-html/README.en.md) | Optional local HTML reader |
| [scripts/](scripts/check-docs.sh) | Documentation validation and generated-data scripts |
| [AGENTS.md](AGENTS.md) | Maintenance guide for AI assistants and collaborators |

## How To Maintain It

After editing Markdown, run:

```bash
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

Use `AGENTS.md` before making larger structural changes.

Do not maintain `00-html/00-docs-data.js` as source content. It is generated from Markdown and should only exist in the local reader or the Release offline package.

To publish an offline package for non-technical readers, build the Release zip:

```bash
bash scripts/build-release-html.sh
```

Then upload `dist/computer-use-guide-html.zip` to the GitHub Release. The zip includes `00-HOME.html`, `00-docs-data.js`, and a short README, so readers can unzip it and open `00-HOME.html` directly.

## Why This Matters

A computer is not just a place to store files and install software. It is the entry point for long-term study, work, and personal information. Without stable habits, problems usually appear later: missing files, unclear versions, too much software, unreliable backups, account risks, and unsafe terminal operations.

This project is not a strict rulebook. It is a practical guide for building habits that reduce confusion, lower risk, and stay maintainable over time.

## Recommended Practices

- Keep a small set of stable rules for files, backups, software, accounts, automation, version control, AI use, and maintenance.
- Use root documents for general habits and topic folders for detailed guidance.
- Send temporary files to one entry point, such as `00_inbox`, then organize them regularly.
- Make important files recoverable before renaming, moving, or archiving them.
- Use AI to assist with organizing, summarizing, indexing, and risk checking, but keep human judgment.
- For project maintenance, read [AGENTS.md](AGENTS.md) first; Codex can also use `.codex/skills/computer-use-guide/SKILL.md`.

## Not Recommended

- Do not use Desktop, Downloads, or Screenshots as long-term storage.
- Do not frequently restructure folders just to feel tidy.
- Do not batch move, rename, or delete files without backup or preview.
- Do not install many overlapping tools.
- Do not treat sync as your only backup.

## Reading Path

| File | Content |
|------|---------|
| [index.zh.md](index.zh.md) | Chinese index |
| [index.en.md](index.en.md) | English index |
| [01-basic-principles.en.md](01-basic-principles.en.md) | Basic computer use principles |
| [02-file-and-folder-management.en.md](02-file-and-folder-management.en.md) | Files, folders, Desktop, Downloads, Screenshots |
| [03-backup-and-sync.en.md](03-backup-and-sync.en.md) | Backup, sync, and recovery |
| [04-software-and-system.en.md](04-software-and-system.en.md) | Software installation and system maintenance |
| [05-security-and-accounts.en.md](05-security-and-accounts.en.md) | Passwords, accounts, downloads, and privacy |
| [06-terminal-and-automation.en.md](06-terminal-and-automation.en.md) | Terminal commands, batch operations, automation |
| [99-checklist.en.md](99-checklist.en.md) | Weekly, monthly, and quarterly checks |

## Topic Modules

| Folder | Content |
|--------|---------|
| [10-file-naming/00-README.en.md](10-file-naming/00-README.en.md) | File naming topic |
| [20-git-use/00-README.en.md](20-git-use/00-README.en.md) | Git and version management |
| [30-ai-use/00-README.en.md](30-ai-use/00-README.en.md) | AI usage habits |
| [40-project-maintenance/00-README.en.md](40-project-maintenance/00-README.en.md) | Project maintenance, structure, and collaboration |
| [AGENTS.md](AGENTS.md) | AI maintenance entry for team members and AI assistants |

## Example

```text
New files enter 00_inbox
Clean Desktop / Downloads / Screenshots / 00_inbox weekly
Put active work in 10_projects
Put references in 30_resources
Put notes in 20_notes
Archive finished or inactive work in 90_archive
Back up important files
Use Git for projects that need history
Generate index.html for messy projects
Verify AI output before acting
Follow AGENTS.md when maintaining this guide
Use index.zh.md / index.en.md as the overview entry
```

## Checklist

- [ ] Do new files have a clear entry point?
- [ ] Are projects, notes, resources, and archives separated?
- [ ] Do you distinguish sync from backup?
- [ ] Do you preview risky commands and batch operations?
- [ ] Do projects that need history use Git?
- [ ] Are messy projects indexed before being reorganized?
- [ ] Is AI output verified before being used?
- [ ] Is this guide maintained according to `AGENTS.md`?

## Self-Check Questions

- [ ] What are the main areas covered by this guide?
- [ ] What problems do `10-file-naming/`, `20-git-use/`, `30-ai-use/`, and `40-project-maintenance/` each solve?
- [ ] Why can AI assist with judgment but not replace human judgment?

---

## Reading Navigation

Previous: None  
Next: [01-basic-principles.en.md](01-basic-principles.en.md)  
Back: Current overview
