---
Title: "项目维护专题总览"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, project_maintenance]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 项目维护专题总览

## 这件事为什么重要

这个项目已经不只是几篇零散笔记，而是一套连续可读的电脑使用手册。后续无论是自己维护、团队协作，还是让 AI 帮忙扩写和整理，都需要一套稳定规则：文档怎么写、目录怎么命名、导航怎么维护、改完怎么检查。

项目维护专题的目标是让这个手册长期保持一致，而不是越写越散。

## 推荐做法

- 新增内容前先判断应该进入主线文档，还是进入专题目录。
- 每篇文档保持相似结构：为什么重要、推荐做法、不推荐做法、示例、检查清单、阅读导航。
- 新增专题时使用编号加 dash 的目录名，例如 `40-project-maintenance/`。
- 改动导航、目录名或文件名后，用搜索检查旧路径是否残留。
- 改动主线阅读路径、专题模块或维护入口后，同时更新置顶入口 `00-html/00-HOME.html`、`index.zh.md` 和 `index.en.md`。
- `00-html/00-HOME.html` 保持左侧导航、右侧阅读页的结构，不把 Markdown 阅读内容追加到页面下方。
- `00-html/00-HOME.html` 左侧导航要列出专题下的子页面，但保持紧凑：专题可折叠，当前专题自动展开，并提供过滤框。
- 每篇底部的阅读导航保持 `上一篇 / 下一篇 / 返回` 格式，HTML 阅读器会把它解析成更清晰的页面跳转按钮。
- 改动 Markdown 正文后，运行 `node scripts/build-docs-data.mjs`，让 `00-html/00-HOME.html` 的内置阅读器同步最新内容。
- 让 AI 参与维护时，优先让它先读根目录 `AGENTS.md`，再执行具体修改；Codex 可以通过项目级 Skill 自动发现同一套规则。

## 不推荐做法

- 不建议把临时想法直接写成强制规则。
- 不建议新增一篇文档但不更新总览和导航。
- 不建议在不同文档里重复讲同一套完整内容。
- 不建议让 AI 在不了解项目结构的情况下直接大改文档。
- 不建议改目录名后不检查链接。

## 阅读路径

| 文件 | 内容 | 适合什么时候看 |
|------|------|----------------|
| [01-writing-style.zh.md](01-writing-style.zh.md) | 写作风格 | 需要新增或改写文档时 |
| [02-navigation-and-structure.zh.md](02-navigation-and-structure.zh.md) | 结构与导航 | 需要调整目录、阅读顺序和链接时 |
| [03-ai-maintenance-skill.zh.md](03-ai-maintenance-skill.zh.md) | 项目级 Skill | 需要理解 `AGENTS.md` 和 Codex Skill 的关系时 |
| [04-team-collaboration.zh.md](04-team-collaboration.zh.md) | 团队协作 | 多人共同维护或审阅时 |
| [05-review-checklist.zh.md](05-review-checklist.zh.md) | 维护检查清单 | 每次改完项目后检查时 |

## 示例

新增专题时的基本流程：

```text
1. 判断专题编号和目录名
2. 新增专题 README 和子文档
3. 更新根目录 00-README.zh.md
4. 更新相关交叉引用
5. 补阅读导航
6. 更新 00-html/00-HOME.html / index.zh.md / index.en.md
7. 重新生成 00-html/00-docs-data.js
8. 搜索旧路径和断链
9. 更新检查清单
```

## 检查清单

- [ ] 新内容是否放在合适层级？
- [ ] 是否更新了根目录总览？
- [ ] 是否维护了上一篇、下一篇、返回链接？
- [ ] 是否同步了 `00-html/00-HOME.html`、`index.zh.md` 和 `index.en.md`？
- [ ] 是否重新生成了 `00-html/00-docs-data.js`？
- [ ] 是否避免重复和口径冲突？
- [ ] 是否让 AI 先读取 `AGENTS.md` 或项目级 Skill？

## 自测问题

- [ ] 为什么这个项目需要单独的维护专题？
- [ ] 新增专题时需要更新哪些地方？
- [ ] AI 参与维护本项目前应该先读取什么？

---

## 阅读导航

上一篇：[../30-ai-use/06-verification-and-privacy.zh.md](../30-ai-use/06-verification-and-privacy.zh.md)  
下一篇：[01-writing-style.zh.md](01-writing-style.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
