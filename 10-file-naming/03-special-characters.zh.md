---
Title: "特殊字符与终端转义规则"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming, terminal]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 特殊字符与终端转义规则

这是一份文件名字符风险速查表，用来判断哪些字符适合长期使用，哪些字符在终端、脚本、URL 或跨平台同步中容易出问题。

---

## 快速结论

| Safety Level | Characters | Can Use? |
|--------------|------------|-----------|
| Forbidden | `/` `\` `\0` | Never |
| Dangerous | space `*` `?` `\|` `<` `>` `&` `;` `$` `!` `` ` `` `#` `@` | Avoid |
| Low Risk | `.` `-` `_` `(` `)` `[` `]` `{` `}` `%` `+` `,` `=` | With care |
| Safe | `a-z` `A-Z` `0-9` `_` `-` `.` | Recommended |

> **Note**: `@` and `&` are **not** safe. `&` is a shell special character (background execution), and `@` has no special meaning but is unnecessary and can cause issues in some legacy systems.

---

## 1. Forbidden Characters (Cannot Use)

These characters are **system-reserved** and cannot be used in filenames on any major operating system.

| Character | Name | Reason |
|-----------|------|--------|
| `/` | Forward slash | Path separator (Unix/macOS/Windows) |
| `\` | Backslash | Path separator / escape character (Windows) |
| `\0` | Null character | String terminator in most programming languages |

> Trying to create a file with these characters will result in an error.

---

## 2. Dangerous Characters (Strongly Avoid)

These characters are **allowed** in filenames but cause major problems in command lines, scripts, or URLs.

| Character | Name | Problem |
|-----------|------|---------|
| space | Space | Requires quotes or escaping in shell; becomes `%20` in URLs |
| `*` | Asterisk | Wildcard — matches any string in shell |
| `?` | Question mark | Wildcard — matches any single character |
| `\|` | Pipe | Pipe symbol in shell |
| `<` | Less than | Input redirection |
| `>` | Greater than | Output redirection |
| `&` | Ampersand | Runs command in background |
| `;` | Semicolon | Command separator |
| `$` | Dollar sign | Variable reference |
| `!` | Exclamation mark | History expansion (bash) |
| `` ` `` | Backtick | Command substitution |
| `#` | Hash | Start of comment (ignores rest of line) |
| `@` | At sign | No shell special meaning, but can cause issues in email systems, legacy tools, and is unnecessary |

### Examples of problems

```bash
# This will NOT work as expected
touch my file.txt        # Creates two files: "my" and "file.txt"
cat *.txt                # Expands to all .txt files
echo $HOME               # Expands to /home/username
touch file&.txt          # Runs `touch file` in background
```

---

## 3. Low Risk Characters (Use with Care)

These characters are generally safe but have **edge cases** to watch out for.

| Character | Name | When It Causes Problems |
|-----------|------|--------------------------|
| `.` | Dot | **At the beginning** → hidden file on Unix/macOS |
| `-` | Hyphen | **At the beginning** → interpreted as command option |
| `_` | Underscore | **At the beginning** → ignored by some tools |
| `(` `)` | Parentheses | Need escaping in shell, but otherwise fine |
| `[` `]` | Square brackets | Used for character range matching |
| `{` `}` | Curly braces | Used for brace expansion in shell |
| `%` | Percent | No shell meaning, but used in URL encoding |
| `+` | Plus | Generally safe, no special meaning |
| `,` | Comma | Generally safe, no special meaning |
| `=` | Equals | Generally safe, no special meaning |

### Solutions for low-risk characters

| Problem | Solution |
|---------|----------|
| Filename starts with `-` | Use `./-filename` or `--` before the name |
| Filename starts with `.` | Accept that it's hidden, or rename without leading dot |
| Need to use parentheses in shell | Escape with `\(` and `\)` |

```bash
# Handling a file named "-help.txt"
cat ./-help.txt
# or
cat -- -help.txt

# Handling a file named "(draft).txt"
cat \(draft\).txt
```

---

## 4. Safe Characters (Recommended)

These characters have **no special meaning** in shells, URLs, or operating systems, and are universally safe.

```
a b c d e f g h i j k l m n o p q r s t u v w x y z
A B C D E F G H I J K L M N O P Q R S T U V W X Y Z
0 1 2 3 4 5 6 7 8 9
_ - .
```

### Best practice for maximum compatibility

```
Use only: a-z 0-9 _ - .
```

- Dot `.` → not at the beginning
- Hyphen `-` → not at the beginning
- Underscore `_` → anywhere, but avoid at the beginning

> **Why not `@` or `&`?**  
> - `&` is a shell special character (background execution) — escaping required.  
> - `@` has no shell meaning but is unnecessary. Using it adds risk with zero benefit. Stick to letters, numbers, underscore, hyphen, and dot.

---

## 5. Escaping in Command Line

When you **must** use special characters, you can escape them.

### Method 1: Backslash `\` (character by character)

```bash
# Filename: my file.txt
cat my\ file.txt

# Filename: $money$.txt
cat \$money\$.txt

# Filename: (draft).txt
cat \(draft\).txt

# Filename: file&.txt
cat file\&.txt
```

### Method 2: Quotes (entire filename)

| Quote Type | Behavior |
|------------|----------|
| Single quotes `'` | Preserves **literal** value of every character |
| Double quotes `"` | Preserves most, but allows `$` and `` ` `` expansion |

```bash
# Single quotes — safest
cat 'my file.txt'
cat '$money$.txt'
cat '(draft).txt'
cat 'file&.txt'

# Double quotes — variable expansion still happens
cat "my file.txt"
echo "$HOME"   # Expands to /home/username
```

### Method 3: `--` for filenames starting with hyphen

```bash
# Filename: -help.txt
cat ./-help.txt
# or
cat -- -help.txt
```

---

## 6. URL Encoding (for Web)

In URLs, special characters are encoded as `%XX` (hexadecimal).

| Character | URL Encoding | Character | URL Encoding |
|-----------|--------------|-----------|--------------|
| space | `%20` | `#` | `%23` |
| `$` | `%24` | `%` | `%25` |
| `&` | `%26` | `+` | `%2B` |
| `/` | `%2F` | `:` | `%3A` |
| `;` | `%3B` | `=` | `%3D` |
| `?` | `%3F` | `@` | `%40` |
| `[` | `%5B` | `]` | `%5D` |

### Good practice for URLs

```bash
# Bad (spaces and underscores)
my file_name.html  →  my%20file_name.html

# Good (hyphens only)
my-file-name.html  →  my-file-name.html
```

---

## 7. Cross-Platform Differences

| Character | Windows | macOS | Linux |
|-----------|---------|-------|-------|
| `\` | ❌ Forbidden | ✅ Allowed | ✅ Allowed |
| `/` | ❌ Forbidden | ❌ Forbidden | ❌ Forbidden |
| `:` | ❌ Forbidden | ⚠️ Allowed (converted to `/` in Finder) | ✅ Allowed |
| `*` `?` `<` `>` `\|` | ❌ Forbidden | ✅ Allowed | ✅ Allowed |
| Leading `.` | Normal file | Hidden file | Hidden file |
| Leading `_` | Normal | Ignored by some tools | Ignored by some tools |

> **Practical takeaway**: If you need cross-platform compatibility (Windows + macOS + Linux), stick to `a-z 0-9 _ - .` and avoid special characters entirely.

---

## 8. Recommended Naming Patterns by Scenario

| Scenario | Recommended Pattern | Example |
|----------|---------------------|---------|
| **Personal documents** | Natural language (spaces OK if GUI-only) | `2025 Report final.docx` |
| **Command-line / scripts** | Lowercase + underscore | `run_backup.sh` |
| **Web resources (URLs)** | Lowercase + hyphen | `about-us.html` |
| **Cross-platform sharing** | Alphanumeric + underscore | `annual_report_2025.pdf` |
| **Source code** | Underscore or camelCase | `user_profile.py` |

---

## 9. Summary Table — Quick Reference

| If you see this... | In shell | In URL | In Windows filename |
|--------------------|----------|--------|---------------------|
| space | escape or quote | `%20` | allowed |
| `*` | escape `\*` | `%2A` | ❌ forbidden |
| `?` | escape `\?` | `%3F` | ❌ forbidden |
| `/` | N/A | `%2F` | ❌ forbidden |
| `\` | N/A | `%5C` | ❌ forbidden |
| `$` | escape `\$` | `%24` | allowed |
| `&` | escape `\&` | `%26` | allowed |
| `#` | escape `\#` | `%23` | allowed |
| `@` | no escape needed | `%40` | allowed (but not recommended) |
| `-` (at start) | `./-file` | same | allowed |
| `.` (at start) | hidden file | same | allowed (not hidden) |

---

## 最终建议

> **The safest filename contains only: letters, numbers, underscore `_`, hyphen `-`, and dot `.` (not at the start).**

Avoid `@`, `&`, and any other special characters unless absolutely necessary. They add no value and create potential problems.

But remember: **rules exist for convenience, not as iron laws.** If you're only storing personal files on your own macOS machine, spaces and Chinese characters are perfectly fine. The right choice depends on your specific scenario.

---

如果只是个人本地使用，空格和中文并不是绝对不能用。但只要文件可能进入终端、脚本、URL、云同步或跨平台共享，就建议使用更保守的字符集合。

## 自测问题

- [ ] 哪些字符属于文件名中的高风险字符？它们在 shell 或 URL 中会造成什么问题？
- [ ] 文件名以 `-` 或 `.` 开头时分别可能发生什么？
- [ ] 什么时候应该用引号或反斜杠转义文件名？

---

## 阅读导航

上一篇：[02-scenario-guide.zh.md](02-scenario-guide.zh.md)  
下一篇：[04-batch-renaming.zh.md](04-batch-renaming.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
