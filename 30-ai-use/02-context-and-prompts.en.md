---
Title: "Context and Prompts"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, prompts]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Context and Prompts

## Why This Matters

AI output depends heavily on context. “This folder is messy” is not enough. Goals, current state, constraints, and output format make results more actionable.

## Recommended Practices

Use this prompt structure:

```text
Goal:
Current situation:
What you need to do:
What not to do:
Output format:
Success criteria:
```

## Not Recommended

- Do not give only vague instructions.
- Do not hide key constraints.
- Do not mix several unrelated goals in one prompt.
- Do not make AI guess the folder structure.

## Example

```text
Goal: Understand this messy project before reorganizing it.
Current situation: It contains PDFs, screenshots, drafts, final reports, and exported images.
What you need to do: Generate a local index.html with main files, entry files, duplicates, and organization suggestions.
What not to do: Do not delete, move, or rename files.
Output format: Local HTML.
Success criteria: I can open it and understand what to organize next.
```

## Checklist

- [ ] Is the goal stated?
- [ ] Is the current situation described?
- [ ] Is the task clear?
- [ ] Are boundaries clear?
- [ ] Is output format specified?

## Self-Check Questions

- [ ] What six parts should a good AI request include?
- [ ] Why is “what not to do” as important as “what to do”?
- [ ] Why is folder structure more useful than just saying a folder is messy?

---

## Reading Navigation

Previous: [01-when-to-use-ai.en.md](01-when-to-use-ai.en.md)  
Next: [03-ai-for-file-and-project-organization.en.md](03-ai-for-file-and-project-organization.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

