---
Title: "Computer Use Guide"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, guide]
Author: "Jiete XUE"
Status: draft
Language: en
---

<div align="center">

# Computer Use Guide

**A bilingual personal computer use handbook for file organization, backups, security, terminal safety, Git, AI-assisted workflows, and long-term project maintenance.**

[中文](00-README.zh.md) | [English](00-README.en.md) | [Reading Index](index.en.md) | [Offline Release](https://github.com/JieteXue/computer-use-guide/releases) | [License](LICENSE)

![Docs](https://img.shields.io/badge/docs-Markdown-2563eb)
![Languages](https://img.shields.io/badge/language-中文%20%7C%20English-0f766e)
![Offline](https://img.shields.io/badge/offline-HTML%20reader-7c3aed)
![Release](https://img.shields.io/github/v/release/JieteXue/computer-use-guide?label=release)
![License](https://img.shields.io/badge/license-MIT-111827)
![Status](https://img.shields.io/badge/status-draft-f59e0b)

</div>

## Overview

This repository is a practical computer use guide, not a software package or a tool catalog. It focuses on habits that make daily computer use easier to maintain over time:

- keeping files, notes, resources, and archives findable;
- separating sync from real backup;
- reducing software and account risk;
- using terminal commands and batch operations carefully;
- using Git for projects that need history;
- using AI for organization, writing, checking, and project maintenance without giving up human judgment.

Markdown files are the source of truth. The HTML reader is a convenient reading interface built from those Markdown files.

## Quick Start

### Recommended: Read the Offline Release

This is the main path for most readers.

1. Open [Releases](https://github.com/JieteXue/computer-use-guide/releases).
2. Download `computer-use-guide-html.zip`.
3. Unzip it.
4. Open `00-HOME.html`.

No Git, Node.js, command line, or repository clone is required.

The Release package contains only the files needed for reading. Internal chapter navigation works inside the HTML reader; source links may open this GitHub repository.

### Preview on GitHub

If you only want a quick look, read the Markdown files directly on GitHub:

- [English index](index.en.md)
- [Chinese index](index.zh.md)
- [Basic principles](01-basic-principles.en.md)
- [Checklist](99-checklist.en.md)

### Maintain or Edit the Guide

Clone the repository only if you want to edit, translate, maintain, or publish a new version.

```bash
git clone https://github.com/JieteXue/computer-use-guide.git
cd computer-use-guide
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

To build the offline Release package:

```bash
bash scripts/build-release-html.sh
```

Upload `dist/computer-use-guide-html.zip` to the GitHub Release.

## License

This project is released under the [MIT License](LICENSE).

## Features

- **Bilingual documentation**: Chinese and English files use explicit `.zh.md` and `.en.md` suffixes.
- **Offline-first reading**: the Release zip opens locally with a browser and does not require setup.
- **Continuous reading flow**: Markdown pages include previous, next, and back navigation.
- **Topic modules**: file naming, Git use, AI use, and project maintenance are separated into numbered folders.
- **AI-aware maintenance**: [AGENTS.md](AGENTS.md) gives project-level instructions for collaborators and AI assistants.
- **Generated reader data**: `00-html/00-docs-data.js` is generated locally and ignored by Git.

## Repository Structure

| Path | Purpose |
|------|---------|
| [00-README.en.md](00-README.en.md) / [00-README.zh.md](00-README.zh.md) | Project overview |
| [index.en.md](index.en.md) / [index.zh.md](index.zh.md) | Full reading index |
| `01-...` to `06-...` | Main handbook chapters |
| [99-checklist.en.md](99-checklist.en.md) / [99-checklist.zh.md](99-checklist.zh.md) | Recurring review checklist |
| [10-file-naming/](10-file-naming/00-README.en.md) | File naming topic |
| [20-git-use/](20-git-use/00-README.en.md) | Git and release topic |
| [30-ai-use/](30-ai-use/00-README.en.md) | AI usage topic |
| [40-project-maintenance/](40-project-maintenance/00-README.en.md) | Project maintenance topic |
| [00-html/](00-html/README.en.md) | Local HTML reader |
| [scripts/](scripts/check-docs.sh) | Validation and build scripts |
| [AGENTS.md](AGENTS.md) | Maintenance guide for collaborators and AI assistants |

## Reading Path

| Order | Chapter |
|-------|---------|
| 0 | [Reading index](index.en.md) |
| 1 | [Basic Principles](01-basic-principles.en.md) |
| 2 | [File and Folder Management](02-file-and-folder-management.en.md) |
| 3 | [Backup and Sync](03-backup-and-sync.en.md) |
| 4 | [Software and System](04-software-and-system.en.md) |
| 5 | [Security and Accounts](05-security-and-accounts.en.md) |
| 6 | [Terminal and Automation](06-terminal-and-automation.en.md) |
| 7 | [Checklist](99-checklist.en.md) |

## Topic Modules

| Topic | Start Here |
|-------|------------|
| File naming | [10-file-naming/00-README.en.md](10-file-naming/00-README.en.md) |
| Git use | [20-git-use/00-README.en.md](20-git-use/00-README.en.md) |
| AI use | [30-ai-use/00-README.en.md](30-ai-use/00-README.en.md) |
| Project maintenance | [40-project-maintenance/00-README.en.md](40-project-maintenance/00-README.en.md) |

## Maintenance Notes

After editing Markdown, run:

```bash
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

Do not edit `00-html/00-docs-data.js` directly. It is generated from Markdown and should only exist in local builds or Release packages.

Before larger structural changes, read [AGENTS.md](AGENTS.md).

## Self-Check Questions

- [ ] Which entry point is recommended for ordinary readers?
- [ ] Which file should not be edited directly because it is generated?
- [ ] What command builds the offline Release package?

---

## Reading Navigation

Previous: None  
Next: [01-basic-principles.en.md](01-basic-principles.en.md)  
Back: Current overview
