---
Title: "项目级 Skill"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, ai, skill, maintenance]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 项目级 Skill

## 这件事为什么重要

当一个项目经常由 AI 协助维护时，只靠 README 不够。README 主要给人看，项目级 Skill 则是给 AI 的维护手册：告诉 AI 这个项目的定位、结构、风格、禁区和验证流程。

为了团队协作，项目级 AI 维护说明应该放在项目根目录：

```text
AGENTS.md
```

这个文件对人和不同 AI 工具都更可见，也更适合提交到版本管理中共享。

Codex 专用的 Skill 仍然可以保留在：

```text
.codex/skills/computer-use-guide/SKILL.md
```

它的作用是让 Codex 自动发现这套规则。也就是说：`AGENTS.md` 是团队协作的通用入口，`.codex/skills/.../SKILL.md` 是 Codex 的适配入口。两者不替代现有文档，而是让 AI 在修改文档前先掌握维护规则。

## 推荐做法

项目级 Skill 应该简短，只写 AI 必须知道的内容：

- 项目定位：个人电脑使用引导与总结。
- 写作风格：中文、建议语气、可执行。
- 文档结构：固定章节和阅读导航。
- 目录规则：编号加 dash。
- 维护规则：新增专题要更新总览、交叉引用、导航和检查清单。
- 安全边界：不要随意删除、移动、重命名用户文件。
- 验证流程：搜索旧路径、检查 Markdown 链接、检查阅读顺序。

## 不推荐做法

- 不建议把所有项目文档复制进 Skill。
- 不建议把 Skill 写成给人看的长教程。
- 不建议在 Skill 里保存隐私信息。
- 不建议让 Skill 和实际项目结构长期不一致。
- 不建议只更新文档，不更新 Skill 中的维护规则。

## 示例

适合写入 Skill 的内容：

```text
When adding a new topic folder, use numbered dash-case directories, add a 00-README.zh.md, update the root README topic table, add reading navigation, and verify old links with rg.
```

不适合写入 Skill 的内容：

```text
完整复制每篇 Markdown 的正文。
```

## 检查清单

- [ ] Skill 是否说明了项目定位？
- [ ] Skill 是否说明了目录和导航规则？
- [ ] Skill 是否包含验证流程？
- [ ] Skill 是否保持简短？
- [ ] `AGENTS.md` 是否和当前项目结构一致？
- [ ] `.codex/skills/.../SKILL.md` 是否指向或同步了 `AGENTS.md`？

## 自测问题

- [ ] `AGENTS.md` 和 `.codex/skills/.../SKILL.md` 的区别是什么？
- [ ] 为什么项目级 AI 指南不应该复制所有正文？
- [ ] 什么时候需要同步更新 `AGENTS.md` 和 Codex Skill？

---

## 阅读导航

上一篇：[02-navigation-and-structure.zh.md](02-navigation-and-structure.zh.md)  
下一篇：[04-team-collaboration.zh.md](04-team-collaboration.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
