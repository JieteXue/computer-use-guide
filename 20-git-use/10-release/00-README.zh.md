---
Title: "发布与版本专题"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, git, release]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 发布与版本专题

## 这件事为什么重要

当一个项目需要交付、分享、部署或长期维护时，仅仅知道“现在是最新版”不够。版本号可以帮助自己和别人判断：这次变化有多大、是否兼容旧版本、是否只是修复问题。

## 推荐做法

- 普通个人项目可以先用日期或简单版本号。
- 软件、插件、网站、脚本工具等项目建议了解语义化版本。
- 发布前先确认当前提交记录清楚。
- 发布内容建议写清楚变化、修复和注意事项。

## 不推荐做法

- 不建议长期使用 `final`、`latest`、`new` 表示版本。
- 不建议在没有说明的情况下频繁改变版本号规则。
- 不建议发布前不确认当前项目状态。

## 阅读路径

| 文件 | 内容 |
|------|------|
| [10-semantic-versioning/00-README.zh.md](10-semantic-versioning/00-README.zh.md) | 语义化版本说明 |
| [10-semantic-versioning/web-link.zh.md](10-semantic-versioning/web-link.zh.md) | 语义化版本官网链接 |

## 检查清单

- [ ] 这个项目是否真的需要版本号？
- [ ] 版本号规则是否清楚？
- [ ] 发布前是否确认了 Git 状态？
- [ ] 是否写下了这次发布改变了什么？

## 自测问题

- [ ] 什么时候一个项目需要版本号？
- [ ] 发布前为什么要确认 Git 状态？
- [ ] 版本号、发布说明和变更记录分别解决什么问题？

---

## 阅读导航

上一篇：[../01-daily-workflow.zh.md](../01-daily-workflow.zh.md)  
下一篇：[10-semantic-versioning/00-README.zh.md](10-semantic-versioning/00-README.zh.md)  
返回：[../../00-README.zh.md](../../00-README.zh.md)
