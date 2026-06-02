---
Title: "Git 使用专题总览"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git, version_control]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# Git 使用专题总览

## 这件事为什么重要

文件管理解决“文件放在哪里”，Git 解决“项目怎样变化”。对于论文、代码、网站、配置、脚本、长期写作项目，只靠文件名里的 `final`、`v2`、`new` 很容易失控。Git 可以记录每次修改，让项目在出错时可以回退，也让发布版本有清楚依据。

这个文件夹是电脑使用手册中的版本管理专题。根目录文档讲通用电脑习惯，本专题记录 Git、提交、分支、版本号和发布相关内容。

## 推荐做法

- 需要长期修改、回退或发布的项目，建议使用 Git。
- 每次提交只记录一个相对清楚的变化，不要把大量无关修改混在一起。
- 提交前先运行 `git status`，确认即将提交的文件。
- 重要项目建议写 README，让未来的自己知道项目用途、结构和运行方式。
- 发布版本时使用稳定版本号规则，例如语义化版本。

## 阅读路径

| 文件 | 内容 | 适合什么时候看 |
|------|------|----------------|
| [01-daily-workflow.zh.md](01-daily-workflow.zh.md) | Git 日常使用流程 | 需要知道平时怎么提交、检查和记录变化时 |
| [10-release/00-README.zh.md](10-release/00-README.zh.md) | 发布与版本专题 | 项目需要交付、发布或标记版本时 |
| [10-release/10-semantic-versioning/00-README.zh.md](10-release/10-semantic-versioning/00-README.zh.md) | 语义化版本说明 | 需要理解 `MAJOR.MINOR.PATCH` 时 |
| [10-release/10-semantic-versioning/web-link.zh.md](10-release/10-semantic-versioning/web-link.zh.md) | 语义化版本官网链接 | 需要查看原始资料时 |

## 不推荐做法

- 不建议用 `final`、`final2`、`really_final` 作为长期版本管理方式。
- 不建议在不看 `git status` 的情况下直接提交。
- 不建议把临时文件、缓存、构建产物全部提交进仓库。
- 不建议频繁修改历史记录，除非明确知道影响范围。
- 不建议把 Git 当作备份的唯一来源；远程仓库和本地备份仍然有必要。

## 示例

一个最小的日常流程：

```bash
git status
git add path/to/file
git commit -m "update computer use guide"
```

如果项目需要发布版本，可以参考：

```text
20-git-use/10-release/
```

其中 [10-release/10-semantic-versioning/00-README.zh.md](10-release/10-semantic-versioning/00-README.zh.md) 说明了语义化版本的基本用法。

## 检查清单

- [ ] 这个项目是否需要记录修改历史？
- [ ] 提交前是否看过 `git status`？
- [ ] 提交内容是否聚焦在一个清楚变化上？
- [ ] 是否避免提交缓存、临时文件和构建产物？
- [ ] 如果要发布，是否有清楚的版本号规则？

## 自测问题

- [ ] Git 解决的是文件管理中的哪一类问题？
- [ ] 为什么 `final_v2_new` 不适合作为长期版本管理方式？
- [ ] 什么类型的项目最应该使用 Git？

---

## 阅读导航

上一篇：[../06-terminal-and-automation.zh.md](../06-terminal-and-automation.zh.md)  
下一篇：[01-daily-workflow.zh.md](01-daily-workflow.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
