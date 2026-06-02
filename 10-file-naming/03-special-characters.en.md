---
Title: "Special Characters and Escaping"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming, terminal]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Special Characters and Escaping

## Why This Matters

Some filename characters are harmless in Finder but risky in terminal, scripts, URLs, or cross-platform sync. This page is a quick risk reference.

## Recommended Practices

Safest default:

```text
a-z 0-9 _ - .
```

Avoid leading dots and leading hyphens unless intentional.

| Level | Characters | Advice |
|-------|------------|--------|
| Forbidden | `/`, `\`, null character | Do not use |
| Dangerous | space, `*`, `?`, `|`, `<`, `>`, `&`, `;`, `$`, `!`, backtick, `#`, `@` | Avoid |
| Low risk | `.`, `-`, `_`, parentheses, brackets, `%`, `+`, `,`, `=` | Use with care |
| Safe | letters, numbers, `_`, `-`, `.` | Recommended |

## Not Recommended

- Do not use `&`, `$`, `*`, `?`, or `#` casually.
- Do not start filenames with `-` unless you know how to handle them.
- Do not use URL-encoded characters as a normal naming style.
- Do not assume a filename that works on macOS works everywhere.

## Example

Escaping in shell:

```bash
cat my\ file.txt
cat '$money$.txt'
cat ./-help.txt
cat -- -help.txt
```

URL-friendly naming:

```text
Bad: my file_name.html
Good: my-file-name.html
```

## Checklist

- [ ] Does the filename use only safe characters?
- [ ] Does it avoid leading `.` and `-`?
- [ ] Will it be used in terminal or URL?
- [ ] Does it need cross-platform compatibility?
- [ ] Are risky characters escaped or removed?

## Self-Check Questions

- [ ] Which filename characters are high-risk, and what can they do in shell or URLs?
- [ ] What can happen when a filename starts with `-` or `.`?
- [ ] When should quotes or backslashes be used for filenames?

---

## Reading Navigation

Previous: [02-scenario-guide.en.md](02-scenario-guide.en.md)  
Next: [04-batch-renaming.en.md](04-batch-renaming.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

