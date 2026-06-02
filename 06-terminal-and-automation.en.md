---
Title: "Terminal and Automation"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, terminal, automation]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Terminal and Automation

## Why This Matters

Terminal commands and scripts can save time, but they can also cause large mistakes quickly. The main risks are recursive deletion, batch moving, batch renaming, permission changes, and commands run in the wrong directory.

## Recommended Practices

- Confirm your current directory before batch operations:

```bash
pwd
ls
```

- Use dry-run before real changes.
- Treat high-risk commands carefully: `rm`, `mv`, `find`, `chmod`, `chown`, `sudo`.
- Save reusable scripts with clear purpose, scope, and risks.
- Verify AI-generated commands before running them. See [30-ai-use/05-ai-for-code-terminal-and-automation.en.md](30-ai-use/05-ai-for-code-terminal-and-automation.en.md).
- Use Git for long-term projects that need history. See [20-git-use/00-README.en.md](20-git-use/00-README.en.md).

## Not Recommended

- Do not copy unknown commands directly from the web or AI output.
- Do not batch rename without preview.
- Do not run recursive delete or move commands on broad directories.
- Do not use `sudo` casually.
- Do not perform uncertain batch operations in cloud sync roots.

## Example

Preview batch renaming before acting:

```bash
find . -depth -name "*" | while read f; do
    oldname=$(basename "$f")
    newname=$(echo "$oldname" | sed 's/, /-/g' | sed 's/\. /_/g' | sed 's/ /_/g')
    if [ "$oldname" != "$newname" ]; then
        echo "$f -> $(dirname "$f")/$newname"
    fi
done
```

## Checklist

- [ ] Did you confirm the current directory?
- [ ] Did batch operations have a dry-run?
- [ ] Do you understand each part of the command?
- [ ] Did you avoid broad risky directories?
- [ ] Did AI-generated commands get explained, previewed, and tested?

## Self-Check Questions

- [ ] Why run `pwd` and `ls` before batch commands?
- [ ] What makes `rm`, `mv`, `find`, `chmod`, and `sudo` risky?
- [ ] Why must AI-generated commands be explained, dry-run, and tested in a small scope?

---

## Reading Navigation

Previous: [05-security-and-accounts.en.md](05-security-and-accounts.en.md)  
Next: [99-checklist.en.md](99-checklist.en.md)  
Back: [00-README.en.md](00-README.en.md)

