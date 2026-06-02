---
Title: "结构与导航"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, navigation, maintenance]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 结构与导航

## 这件事为什么重要

这个项目由多个 Markdown 文件组成。如果没有稳定的目录结构和阅读导航，文档会再次变成分散笔记。结构和导航的作用是让读者既可以从总览进入，也可以按上一篇、下一篇连续阅读。

## 推荐做法

目录层级建议保持：

```text
README.md：GitHub 默认入口，符号链接到 00-README.en.md
根目录：通用主线文档，使用 `.zh.md` / `.en.md` 双语文件
10-file-naming/：文件命名专题
20-git-use/：Git 和版本管理专题
30-ai-use/：AI 使用专题
40-project-maintenance/：项目维护专题
00-html/：本地 HTML 阅读器和生成数据
```

新增专题时：

- 使用编号加 dash 的目录名。
- 每个专题从 `00-README.zh.md` 和 `00-README.en.md` 开始。
- 子文档从 `01-...zh.md` / `01-...en.md` 顺序编号。
- 参考资料可以放在较后编号，例如 `90-downloaded/`。
- 保留根目录 `README.md` 符号链接，方便 GitHub 显示项目首页。
- 更新根目录 `00-README.zh.md` 的专题模块表。
- 如果阅读路径或专题列表变化，同步更新置顶入口 `00-html/00-HOME.html`、`index.zh.md` 和 `index.en.md`。

每篇文档底部保持：

```text
## 阅读导航

上一篇：上一页链接
下一篇：下一页链接
返回：上级总览链接
```

## 不推荐做法

- 不建议新增孤立 Markdown。
- 不建议目录名混用下划线和 dash。
- 不建议改文件名后不改链接。
- 不建议让专题 README 缺少阅读路径。
- 不建议把参考资料放进主阅读链，除非它确实需要连续阅读。

## 示例

新增 `50-example-topic/` 时，应至少包含：

```text
50-example-topic/
  00-README.zh.md
  00-README.en.md
  01-first-topic.zh.md
  01-first-topic.en.md
```

并更新：

```text
00-README.zh.md
相关专题的交叉引用
上一篇/下一篇导航
99-checklist.zh.md
99-checklist.en.md
index.zh.md
index.en.md
00-html/00-HOME.html
```

## 检查清单

- [ ] 新目录是否使用编号加 dash？
- [ ] 专题是否有 `00-README.zh.md` 和 `00-README.en.md`？
- [ ] 根目录总览是否已更新？
- [ ] `00-html/00-HOME.html` / `index.zh.md` / `index.en.md` 是否已更新？
- [ ] 上一篇、下一篇、返回是否正确？
- [ ] 是否搜索过旧路径残留？

## 自测问题

- [ ] 新增一个专题目录时，命名和 README 应该满足什么规则？
- [ ] 为什么中英文文件都需要明确 `.zh.md` / `.en.md` 后缀？
- [ ] 改名后为什么必须搜索旧路径残留？

---

## 阅读导航

上一篇：[01-writing-style.zh.md](01-writing-style.zh.md)  
下一篇：[03-ai-maintenance-skill.zh.md](03-ai-maintenance-skill.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
