---
Title: "Git 日常使用流程"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# Git 日常使用流程

## 这件事为什么重要

Git 的价值不是让项目看起来专业，而是让修改历史可追踪、错误可回退、阶段成果可保存。对于长期项目，Git 比 `final_v2_new` 这类文件名更可靠。

## 推荐做法

日常最小流程：

```bash
git status
git add path/to/file
git commit -m "describe the change"
```

提交前先看 `git status`，确认哪些文件被修改、哪些文件未追踪。提交信息应该说明这次改变了什么，而不是只写 `update`。

建议提交的时机：

- 完成一个小功能。
- 改完一组相关文档。
- 修复一个明确问题。
- 做批量整理前后分别提交。
- 发布或交付前提交。

## 不推荐做法

- 不建议把大量无关修改塞进一个提交。
- 不建议提交缓存、临时文件、导出文件和个人隐私文件。
- 不建议在不看 `git status` 的情况下直接 `git add .`。
- 不建议把 Git 当作唯一备份。

## 示例

整理文档时可以这样做：

```bash
git status
git add 00-README.zh.md 10-file-naming/00-README.zh.md
git commit -m "organize computer use guide structure"
```

如果要检查某次提交改了什么：

```bash
git show
```

## 检查清单

- [ ] 提交前是否运行了 `git status`？
- [ ] 这次提交是否只包含一个清楚主题？
- [ ] 是否排除了临时文件和缓存？
- [ ] 提交信息是否能让未来的自己看懂？
- [ ] 重要项目是否还有 Git 之外的备份？

## 自测问题

- [ ] 为什么提交前要先看 `git status`？
- [ ] 一个好的提交应该包含什么范围的修改？
- [ ] 为什么不建议不检查就直接 `git add .`？

---

## 阅读导航

上一篇：[00-README.zh.md](00-README.zh.md)  
下一篇：[10-release/00-README.zh.md](10-release/00-README.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
