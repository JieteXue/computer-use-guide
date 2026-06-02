---
Title: "Verification and Privacy"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, privacy]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Verification and Privacy

## Why This Matters

AI can be useful and still be wrong. The key is a verification workflow. AI may also see private information, so you need clear boundaries for what can be shared, what should be desensitized, and what should not be given to AI.

## Recommended Practices

Check:

- Facts.
- Links and paths.
- Command scope.
- File changes.
- Dry-run, diff, or preview.
- Backup or recovery path.

When modifying code or documents, check:

```text
diff
test results
file paths
added and removed content
whether unrelated files changed
```

## Privacy Boundaries

Do not directly share:

- Passwords, keys, API tokens.
- ID, passport, bank card information.
- Private chat records.
- Undesensitized contracts, medical records, or financial records.
- Confidential school or work materials.
- Account recovery codes.

## Not Recommended

- Do not treat AI output as final fact.
- Do not upload sensitive files without desensitization.
- Do not ask AI to store or organize passwords.
- Do not accept broad changes without reviewing diff.
- Do not skip tests or previews.

## Checklist

- [ ] Were facts checked?
- [ ] Were paths, commands, and scope checked?
- [ ] Was diff or preview reviewed?
- [ ] Was sensitive information avoided?
- [ ] Did a human keep final judgment?

## Self-Check Questions

- [ ] What should be checked when verifying AI output?
- [ ] What information should not be given directly to AI?
- [ ] How should sensitive material be desensitized if AI must help process it?

---

## Reading Navigation

Previous: [05-ai-for-code-terminal-and-automation.en.md](05-ai-for-code-terminal-and-automation.en.md)  
Next: [../40-project-maintenance/00-README.en.md](../40-project-maintenance/00-README.en.md)  
Back: [../00-README.en.md](../00-README.en.md)

