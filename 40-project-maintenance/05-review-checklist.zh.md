---
Title: "维护检查清单"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, review, maintenance]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 维护检查清单

## 这件事为什么重要

文档项目最容易出现的小问题是链接失效、导航断开、同一概念多处说法不一致。每次修改后做一次轻量检查，可以避免项目慢慢变乱。

## 推荐做法

每次改完文档后检查：

```text
文件是否放在正确目录
根目录 README 是否需要更新
专题 README 是否需要更新
上一篇/下一篇/返回是否正确
是否有旧路径残留
是否有重复或冲突表述
是否需要更新 99-checklist.zh.md / 99-checklist.en.md
是否需要更新 index.zh.md / index.en.md
是否需要更新 00-html/00-HOME.html
是否需要重新生成 00-html/00-docs-data.js
是否需要更新 AGENTS.md 或项目级 Skill
```

建议使用搜索辅助检查：

```bash
rg "旧目录名|旧文件名"
rg "TODO|TBD|必须"
rg "上一篇|下一篇|返回"
```

## 不推荐做法

- 不建议只看新增文件，不看交叉引用。
- 不建议只检查正文，不检查导航。
- 不建议改目录名后不搜索旧路径。
- 不建议让 AI 修改后不看 diff。

## 示例

新增一个专题后，至少检查：

```text
00-README.zh.md 是否加入专题模块
新专题是否有 00-README.zh.md
新专题内部导航是否完整
相关旧文档是否加了交叉引用
99-checklist.zh.md / 99-checklist.en.md 是否需要新增检查项
index.zh.md / index.en.md 是否需要更新
00-html/00-HOME.html 是否需要更新
00-html/00-docs-data.js 是否已重新生成
AGENTS.md 是否需要更新
.codex/skills/computer-use-guide/SKILL.md 是否仍然指向 AGENTS.md
```

## 检查清单

- [ ] 根目录 README 是否已更新？
- [ ] 专题 README 是否已更新？
- [ ] `00-html/00-HOME.html`、`index.zh.md`、`index.en.md` 是否已更新？
- [ ] 如果修改了 Markdown 内容，是否运行了 `node scripts/build-docs-data.mjs`？
- [ ] 阅读导航是否完整？
- [ ] 是否搜索旧路径残留？
- [ ] 是否检查 AI 输出和 diff？
- [ ] 是否更新 `AGENTS.md`？
- [ ] Codex Skill 是否仍然和 `AGENTS.md` 一致？

## 自测问题

- [ ] 每次文档改完后，最应该检查哪几类问题？
- [ ] 为什么导航检查和正文检查同样重要？
- [ ] 什么时候需要更新 `00-html/00-HOME.html`、`99-checklist.zh.md`、`AGENTS.md` 或项目级 Skill？

---

## 阅读导航

上一篇：[04-team-collaboration.zh.md](04-team-collaboration.zh.md)  
下一篇：无  
返回：[../00-README.zh.md](../00-README.zh.md)
