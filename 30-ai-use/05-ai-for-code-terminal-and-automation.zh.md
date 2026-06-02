---
Title: "AI 辅助代码、终端与自动化"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, terminal, automation]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# AI 辅助代码、终端与自动化

## 这件事为什么重要

AI 可以解释命令、生成脚本、检查错误、设计 dry-run 流程，但终端和自动化天然带有风险。命令一旦执行，可能移动、覆盖、删除或修改权限。因此 AI 生成的命令不能直接运行，必须先理解、预览、小范围测试。

## 推荐做法

让 AI 辅助终端和脚本时，建议要求它：

- 解释每条命令的作用。
- 说明影响范围。
- 先给 dry-run 版本。
- 标出高风险部分。
- 给出小范围测试方法。
- 说明如何撤回或恢复。

看到这些命令时尤其谨慎：

```text
rm
mv
find
chmod
chown
sudo
rsync
```

## 不推荐做法

- 不建议复制 AI 生成的命令后直接执行。
- 不建议运行自己看不懂的脚本。
- 不建议让 AI 一步生成并执行删除命令。
- 不建议在没有备份的情况下对大目录运行批量操作。
- 不建议把密钥、令牌、密码粘贴给 AI 排查。

## 示例

更安全的提问方式：

```text
我想批量重命名这个小目录中的文件。请先给 dry-run 命令，只输出会发生什么，不要实际移动或重命名。请逐行解释命令，并指出风险。
```

检查脚本时可以这样写：

```text
请检查这个脚本是否可能删除、覆盖或移动错误文件。请列出高风险命令、影响范围和建议的测试方法。
```

## 检查清单

- [ ] AI 是否解释了命令作用？
- [ ] 是否有 dry-run 版本？
- [ ] 是否确认了当前目录和影响范围？
- [ ] 是否先在小目录测试？
- [ ] 是否有备份或恢复方式？

## 自测问题

- [ ] 让 AI 生成终端命令时，应该要求它额外说明什么？
- [ ] 为什么 `rm`、`mv`、`find`、`sudo` 这类命令要特别谨慎？
- [ ] 什么是一个更安全的 AI 生成脚本流程？

---

## 阅读导航

上一篇：[04-ai-for-writing-and-summarizing.zh.md](04-ai-for-writing-and-summarizing.zh.md)  
下一篇：[06-verification-and-privacy.zh.md](06-verification-and-privacy.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)

