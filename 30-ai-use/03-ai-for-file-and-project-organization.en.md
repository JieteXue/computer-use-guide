---
Title: "AI for File and Project Organization"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, files]
Author: "Jiete XUE"
Status: draft
Language: en
---

# AI for File and Project Organization

## Why This Matters

The messier a folder is, the less suitable it is for immediate moving, renaming, or deletion. First build a map. AI can read the structure and generate a local `index.html` to show project components, entry files, duplicates, and organization order.

## Recommended Practices

```text
1. Keep the original folder unchanged
2. Let AI read structure and necessary file content
3. Generate local index.html
4. Review it manually
5. Create an organization plan
6. Move, rename, or archive in batches
7. Check results after each step
```

`index.html` should include:

```text
Project overview
Folder structure
Important entry files
File type statistics
Possible duplicates or outdated files
Suggested organization steps
Files not to delete yet
Questions needing human confirmation
```

### Using AI with `raw + wiki`

For complex projects, separate original material from explanations:

```text
project_name/
  raw/
  wiki/
```

Ask AI to:

- Read the structure of `raw/`.
- Identify main file types and possible entry files.
- Generate `00-index.md`, `file-map.md`, or `index.html` inside `wiki/`.
- List uncertain files for human confirmation.
- Suggest batch organization steps.

Do not ask AI to directly modify `raw/`. The `raw/` folder should preserve original materials; `wiki/` is where summaries, explanations, and navigation evolve.

## Not Recommended

- Do not let AI directly delete files.
- Do not let AI batch move files without backup.
- Do not treat “unknown” as “useless.”
- Do not reorganize broad cloud sync roots directly.
- Do not reorganize everything in one pass.

## Example

```text
Read this project folder and generate local index.html. Include overview, structure, important files, file type statistics, suspected duplicates, organization steps, files not to delete, and open questions.

Do not delete, move, or rename anything.
```

For `raw + wiki`:

```text
Read the structure of raw/. Do not modify files in raw/. Generate wiki/00-index.md and wiki/file-map.md explaining file groups, likely entry files, uncertain files, and next organization steps.
```

## Checklist

- [ ] Was the original folder kept unchanged?
- [ ] Was `index.html` or an equivalent index generated?
- [ ] Were original materials kept in `raw/` and explanations written into `wiki/`?
- [ ] Are uncertain files listed for confirmation?
- [ ] Is backup or recovery available?
- [ ] Was automatic deletion avoided?

## Self-Check Questions

- [ ] What is the purpose of an AI-generated `index.html`?
- [ ] In `raw + wiki`, where should AI read and where should it write?
- [ ] Why should AI not directly delete, move, or rename files?

---

## Reading Navigation

Previous: [02-context-and-prompts.en.md](02-context-and-prompts.en.md)  
Next: [04-ai-for-writing-and-summarizing.en.md](04-ai-for-writing-and-summarizing.en.md)  
Back: [../00-README.en.md](../00-README.en.md)
