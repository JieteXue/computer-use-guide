---
Title: "AI 使用专题总览"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# AI 使用专题总览

## 这件事为什么重要

AI 可以成为电脑使用中的辅助层：帮你整理混乱文件夹、总结长文档、生成草稿、解释命令、检查脚本风险、提供第二视角。它适合处理低风险、高重复、可验证的任务，不适合替代最终判断。

这个专题的目标不是列出 AI 工具清单，而是说明怎样把 AI 安全地纳入日常电脑使用流程。尤其要记住：AI 可以提出整理方案，但不应该直接决定删除、移动、重命名重要文件；AI 可以生成命令，但命令必须先解释、预览、小范围测试。

## 推荐做法

- 把 AI 当作辅助整理、辅助写作、辅助检查的工具。
- 给 AI 清楚的目标、上下文、限制和输出格式。
- 让 AI 先生成计划、索引或草稿，再由自己确认。
- 对 AI 输出做验证：检查事实、路径、命令影响范围和文件变更。
- 涉及隐私、账号、合同、证件、密钥时，先脱敏再处理。
- 如果 AI 要长期维护这个手册，先读取 [../AGENTS.zh.md](../AGENTS.md)，再参考 [../40-project-maintenance/03-ai-maintenance-skill.zh.md](../40-project-maintenance/03-ai-maintenance-skill.zh.md)。

## 不推荐做法

- 不建议让 AI 直接决定删除、移动或重命名重要文件。
- 不建议把密码、密钥、证件号码、私人聊天记录直接交给 AI。
- 不建议复制 AI 给出的命令后直接运行。
- 不建议把 AI 输出当作最终事实。
- 不建议用 AI 替代法律、医疗、财务等高风险判断。

## 阅读路径

| 文件 | 内容 | 适合什么时候看 |
|------|------|----------------|
| [01-when-to-use-ai.zh.md](01-when-to-use-ai.zh.md) | 什么时候适合用 AI | 判断一个任务要不要交给 AI 辅助时 |
| [02-context-and-prompts.zh.md](02-context-and-prompts.zh.md) | 上下文和提示词 | 需要让 AI 更准确地理解任务时 |
| [03-ai-for-file-and-project-organization.zh.md](03-ai-for-file-and-project-organization.zh.md) | 文件夹和项目整理 | 文件夹混乱、需要生成 `index.html` 时 |
| [04-ai-for-writing-and-summarizing.zh.md](04-ai-for-writing-and-summarizing.zh.md) | 写作与总结 | 需要摘要、改写、提纲或统一文档风格时 |
| [05-ai-for-code-terminal-and-automation.zh.md](05-ai-for-code-terminal-and-automation.zh.md) | 代码、终端与自动化 | 需要 AI 辅助命令、脚本和代码时 |
| [06-verification-and-privacy.zh.md](06-verification-and-privacy.zh.md) | 验证与隐私 | 需要检查 AI 输出或处理敏感信息时 |
| [../AGENTS.zh.md](../AGENTS.md) | AI 项目维护入口 | 团队成员或其他 AI 需要维护本项目时 |
| [../40-project-maintenance/03-ai-maintenance-skill.zh.md](../40-project-maintenance/03-ai-maintenance-skill.zh.md) | 项目级 Skill | 需要理解通用 AI 入口和 Codex Skill 的关系时 |

## 示例

一个安全的 AI 使用流程：

```text
先说明目标和当前情况
让 AI 给出计划或索引
人工确认哪些建议可执行
先预览或小范围测试
再执行实际整理、修改或命令
最后检查结果
```

## 检查清单

- [ ] 这个任务是否低风险、可验证？
- [ ] 是否给了 AI 足够上下文？
- [ ] 是否明确告诉 AI 不要直接执行高风险操作？
- [ ] 是否验证了 AI 的输出？
- [ ] 是否避免上传敏感信息？
- [ ] 如果是维护本项目，是否参考了项目级 Skill？

## 自测问题

- [ ] AI 在这个手册中的定位是什么？
- [ ] 为什么 AI 适合做索引、总结和草稿，而不适合直接做最终判断？
- [ ] 维护本项目时，为什么应先读 `AGENTS.md`？

---

## 阅读导航

上一篇：[../99-checklist.zh.md](../99-checklist.zh.md)  
下一篇：[01-when-to-use-ai.zh.md](01-when-to-use-ai.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
