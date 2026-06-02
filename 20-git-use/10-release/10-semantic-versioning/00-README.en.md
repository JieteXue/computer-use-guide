---
Title: "Semantic Versioning"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git, semantic_versioning]
Author: "Jiete XUE"
Status: draft
Language: en
---

# Semantic Versioning

## Why This Matters

Semantic versioning uses version numbers to express the type of change. It is useful for software, plugins, tools, APIs, and websites that need compatibility expectations.

## Recommended Practices

Common format:

```text
MAJOR.MINOR.PATCH
```

| Part | Increase When | Example |
|------|---------------|---------|
| `MAJOR` | Incompatible changes | `1.4.2` -> `2.0.0` |
| `MINOR` | Compatible new features | `1.4.2` -> `1.5.0` |
| `PATCH` | Fixes or small changes | `1.4.2` -> `1.4.3` |

## Not Recommended

- Do not force semantic versioning onto every project.
- Do not change version numbers without recording why.
- Do not put breaking changes into PATCH releases.

## Example

```text
1.0.0  First stable version
1.1.0  Compatible new feature
1.1.1  Small fix
2.0.0  Breaking change
```

Official reference: [web-link.en.md](web-link.en.md).

## Checklist

- [ ] Is the project released or depended on by others?
- [ ] Does this change break compatibility?
- [ ] Is it a feature or a fix?
- [ ] Does the version number match the change?

## Self-Check Questions

- [ ] What do `MAJOR`, `MINOR`, and `PATCH` mean?
- [ ] What kind of change should increase MAJOR rather than PATCH?
- [ ] Why does not every personal project need semantic versioning?

---

## Reading Navigation

Previous: [../00-README.en.md](../00-README.en.md)  
Next: [web-link.en.md](web-link.en.md)  
Back: [../../../00-README.en.md](../../../00-README.en.md)
