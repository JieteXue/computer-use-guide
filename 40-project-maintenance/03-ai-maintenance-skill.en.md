---
Title: "Project-Level AI Guide and Skill"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, skill, maintenance]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Project-Level AI Guide and Skill

## Why This Matters

When AI frequently helps maintain a project, README files are not enough. The project needs an AI-facing maintenance guide that explains purpose, structure, style, boundaries, and verification.

The shared team entry is:

```text
AGENTS.md
```

The Codex-specific adapter is:

```text
.codex/skills/computer-use-guide/SKILL.md
```

`AGENTS.md` is the portable source for team members and other AI tools. The Codex Skill helps Codex discover the same rules.

## Recommended Practices

The AI guide should stay short and include:

- Project purpose.
- Writing style.
- Standard document structure.
- Numbered dash-case directory rules.
- Maintenance workflow.
- Safety boundaries.
- Verification steps.

## Not Recommended

- Do not copy all project documents into the Skill.
- Do not turn the Skill into a long human tutorial.
- Do not store private information in it.
- Do not let it drift away from the actual structure.

## Checklist

- [ ] Does `AGENTS.md` match the current project?
- [ ] Does the Codex Skill point to `AGENTS.md`?
- [ ] Are directory and navigation rules included?
- [ ] Are verification steps included?
- [ ] Is the content short?

## Self-Check Questions

- [ ] What is the difference between `AGENTS.md` and `.codex/skills/.../SKILL.md`?
- [ ] Why should the project-level AI guide not copy all page content?
- [ ] When should `AGENTS.md` and the Codex Skill be updated together?

---

## Reading Navigation

Previous: [02-navigation-and-structure.en.md](02-navigation-and-structure.en.md)  
Next: [04-team-collaboration.en.md](04-team-collaboration.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

