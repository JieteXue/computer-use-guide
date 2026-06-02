---
Title: "文件命名场景选择"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 文件命名场景选择

## 这件事为什么重要

文件命名没有一套放在所有地方都最好的规则。个人文档、终端脚本、Web 资源、跨平台共享、临时文件面对的问题不同，命名策略也应该不同。

## 推荐做法

先判断文件会在哪里使用：

| 场景 | 推荐风格 | 示例 |
|------|----------|------|
| 个人本地文档 | 中文或自然语言可以接受 | `2026年个人总结.docx` |
| 长期归档文件 | 日期 + 描述 | `2026-06-02_tax_document.pdf` |
| 命令行和脚本 | 小写 + 下划线 | `run_analysis.py` |
| 代码项目 | 服从语言和项目惯例 | `user_profile.py`、`userProfile.ts` |
| Web 资源 | 小写 + 连字符 | `getting-started-guide.html` |
| 跨平台共享 | 字母数字 + `_` + `-` + `.` | `annual_report_2026_v03.pdf` |
| 临时草稿 | `tmp_` 或 `draft_` 前缀 | `draft_email.md` |

## 空格、下划线、连字符怎么选

| 分隔符 | 优点 | 风险 | 适合场景 |
|--------|------|------|----------|
| 空格 | 阅读自然 | 终端需要转义，URL 会变成 `%20` | 纯个人 GUI 场景 |
| `_` | 终端友好，代码友好 | 链接下划线中不易辨认 | 本地文件、脚本、数据 |
| `-` | URL 友好，视觉清楚 | 在部分语言中不能做标识符 | Web、公开资源 |

默认建议：本地长期文件用 `_`，Web 资源用 `-`。

## 不推荐做法

- 不建议把 Web 命名规则强行套到所有个人文件。
- 不建议把 Finder 中看着顺眼的空格文件名直接用于脚本或 URL。
- 不建议只因为“中文直观”就把需要跨平台共享的文件全部用中文命名。
- 不建议用 `v2`、`final`、`new` 代替真正的日期、版本或 Git 记录。

## 示例

同一个资料在不同场景下可以这样命名：

```text
个人本地：Python编程_从入门到实践.pdf
归档资料：2026-06-02_python_programming_notes.pdf
Web 下载：python-programming-guide.pdf
脚本处理：python_programming_guide.pdf
```

## 检查清单

- [ ] 这个文件是否会被终端或脚本处理？
- [ ] 这个文件是否会出现在 URL 中？
- [ ] 这个文件是否需要发给 Windows/Linux 用户？
- [ ] 这个文件是否只是个人本地使用？
- [ ] 当前命名风格是否和同目录文件一致？

## 自测问题

- [ ] 空格、下划线、连字符分别适合什么场景？
- [ ] 为什么 Web 资源更适合连字符，而本地脚本更适合下划线？
- [ ] 中文文件名在什么情况下可以用，什么情况下应该谨慎？

---

## 阅读导航

上一篇：[01-default-rules.zh.md](01-default-rules.zh.md)  
下一篇：[03-special-characters.zh.md](03-special-characters.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
