---
Title: "文件与文件夹管理"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, files, folders]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 文件与文件夹管理

## 这件事为什么重要

文件管理混乱通常不是因为文件太多，而是因为入口太多、命名不稳定、目录含义不清楚。好的文件管理应该让自己在几个月后仍然能判断：这个文件是什么、属于哪个项目、是否还需要保留、能否安全删除。

## 推荐做法

### 使用稳定的顶层目录

建议从少量顶层目录开始：

```text
00_inbox
10_projects
20_notes
30_resources
40_work
50_personal
90_archive
99_review_delete
```

含义建议如下：

| 目录 | 用途 |
|------|------|
| `00_inbox` | 临时收集入口 |
| `10_projects` | 正在推进、有明确产出的项目 |
| `20_notes` | 自己写下并消化过的笔记 |
| `30_resources` | 外部资料、PDF、书、教程、素材 |
| `40_work` | 工作相关文件 |
| `50_personal` | 个人事务、证件、生活资料 |
| `90_archive` | 已完成或暂时不用但需要保留的内容 |
| `99_review_delete` | 准备删除但还需要观察的内容 |

### 区分项目、资料、笔记、归档

- 项目：自己正在产出的东西，例如论文、代码、报告、课程作业。
- 资料：外部输入，例如书、论文、网页下载、课程材料。
- 笔记：自己整理和理解后的内容。
- 归档：暂时不用，但未来可能需要查证的内容。

### 使用 `raw + wiki` 处理复杂文件夹

如果一个项目或资料夹里同时有原始材料、截图、下载文件、草稿、最终产物和整理笔记，可以考虑使用 `raw + wiki` 的结构：

```text
project_name/
  raw/
  wiki/
```

两者的含义不同：

| 目录 | 用途 |
|------|------|
| `raw/` | 保存原始材料，不轻易改名、删改或重排 |
| `wiki/` | 保存整理后的说明、索引、摘要、决策记录和导航 |

`raw/` 的重点是保真。下载来的 PDF、原始截图、旧版本资料、别人发来的压缩包、实验数据、导出结果，都可以先放在这里。除非已经确认用途，不建议急着清理。

`wiki/` 的重点是理解。这里可以放：

```text
00-index.md
01-summary.md
02-file-map.md
03-decisions.md
04-next-actions.md
```

这种模式适合资料量大、来源复杂、短期内不确定哪些文件有用的项目。先把原始材料保存在 `raw/`，再在 `wiki/` 中解释它们是什么、怎么用、哪些需要后续处理。这样可以避免为了“整理干净”而破坏原始资料。

### 文件命名保持场景化

文件命名不是本篇的附带内容，而是已经单独整理成了专题模块：[10-file-naming/00-README.zh.md](10-file-naming/00-README.zh.md)。本篇只保留和文件夹管理直接相关的默认规则；具体到 Web 资源、LaTeX、特殊字符、批量重命名时，应进入 `10-file-naming/` 查细节。

个人默认规则可以简化为：

```text
普通文件：YYYY-MM-DD_description.ext
代码脚本：snake_case.ext
Web 资源：kebab-case.ext
临时文件：tmp_description.ext
归档文件：description_YYYY-MM-DD.zip
```

更具体的命名建议：

- 个人默认规则：[10-file-naming/01-default-rules.zh.md](10-file-naming/01-default-rules.zh.md)
- 场景选择：[10-file-naming/02-scenario-guide.zh.md](10-file-naming/02-scenario-guide.zh.md)
- 特殊字符和转义：[10-file-naming/03-special-characters.zh.md](10-file-naming/03-special-characters.zh.md)
- 批量重命名：[10-file-naming/04-batch-renaming.zh.md](10-file-naming/04-batch-renaming.zh.md)
- Web 文件命名参考：[10-file-naming/10-web-link.zh.md](10-file-naming/10-web-link.zh.md)

### 管理桌面、下载和截图

建议把这三个位置当作临时区域：

```text
Desktop
Downloads
Screenshots
```

桌面只放当天正在处理的内容；下载文件夹每周清理；截图进入统一截图目录，能删除的及时删除，需要保留的移动到项目、笔记或资料目录。

### 混乱项目可以先生成 `index.html`

如果一个项目或文件夹已经比较乱，不建议一开始就急着重命名、移动或删除。更稳妥的做法是先让 AI 读取整个文件夹，生成一个本地 `index.html`，作为这个文件夹的可视化索引。具体流程可以参考 [30-ai-use/03-ai-for-file-and-project-organization.zh.md](30-ai-use/03-ai-for-file-and-project-organization.zh.md)。

这个 `index.html` 不是网站发布页，而是给自己看的本地导航页。它可以放在项目根目录，用系统默认方式打开，帮助快速理解：

- 这个文件夹里有哪些主要子目录。
- 每类文件大概是什么用途。
- 哪些文件可能是入口文件、最终产物、草稿、素材或归档。
- 哪些文件名不清楚，需要后续人工确认。
- 哪些内容可能重复、过期或可以移动到 `90_archive`。
- 哪些文件不建议马上删除，因为可能被其他文件引用。

这种方式适合处理这些场景：

```text
一个长期没有整理的课程文件夹
一个包含很多 PDF、截图、草稿和最终版的项目
一个从旧电脑迁移过来的资料目录
一个别人发来的压缩包解压后的文件夹
一个代码、文档、图片、导出结果混在一起的项目
```

如果使用 `raw + wiki`，可以让 AI 优先读取 `raw/` 的结构，然后在 `wiki/` 里生成说明文件，而不是直接改动 `raw/` 中的原始文件。

建议让 AI 生成的 `index.html` 至少包含这些部分：

```text
项目概览
目录结构
重要文件入口
文件类型统计
可能重复或过期的文件
建议整理步骤
暂时不要删除的文件
后续待确认问题
```

这样做的好处是先建立“地图”，再决定如何整理。尤其是文件很多、来源复杂、时间跨度很长的目录，直接移动文件容易破坏引用关系；先生成索引，可以降低误删、误移和重复整理的风险。

需要注意的是，`index.html` 只能辅助判断，不能替代备份。生成索引前后都不应该自动删除文件；真正移动、重命名、删除前，仍然建议先备份并列出计划。AI 的整理建议也需要人工确认，尤其是“可能重复”“可能过期”“可以删除”这类判断。

## 不推荐做法

- 不建议用桌面作为长期目录。
- 不建议把项目文件、外部资料、个人笔记混在同一层级。
- 不建议在一个目录里同时使用空格、下划线、连字符、中文、英文多种命名风格。
- 不建议把所有文件都塞进一个“资料”目录。
- 不建议为了排序随意添加没有含义的数字前缀。

## 示例

一个学习项目可以这样组织：

```text
10_projects/2026_spring_quantum_mechanics/
20_notes/quantum_mechanics/
30_resources/physics_books/
90_archive/2025_finished_courses/
```

一个报告项目可以这样组织：

```text
10_projects/report_2026_q2/
10_projects/report_2026_q2/_assets/
10_projects/report_2026_q2/draft/
10_projects/report_2026_q2/output/
```

一个复杂资料项目可以这样组织：

```text
10_projects/literature_review/
10_projects/literature_review/raw/
10_projects/literature_review/wiki/
10_projects/literature_review/wiki/00-index.md
10_projects/literature_review/wiki/01-paper-summary.md
10_projects/literature_review/wiki/02-reading-plan.md
```

如果这个项目需要长期修改、回退版本或发布成果，可以再配合 [20-git-use/00-README.zh.md](20-git-use/00-README.zh.md) 使用 Git 管理变化。

一个混乱项目可以先这样处理：

```text
1. 不移动文件，先保留原状
2. 让 AI 读取整个项目结构
3. 生成 index.html 作为目录索引
4. 根据索引确认入口文件、重复文件、归档文件
5. 再分批重命名、移动或归档
```

## 检查清单

- [ ] 新文件是否先进入了明确入口？
- [ ] 桌面是否只保留当前正在处理的内容？
- [ ] 下载文件夹是否每周清理？
- [ ] 项目、资料、笔记是否分开？
- [ ] 复杂项目是否区分了 `raw/` 原始材料和 `wiki/` 整理说明？
- [ ] 文件命名是否在同一目录内保持一致？
- [ ] 混乱项目是否先生成了 `index.html` 辅助判断，而不是直接批量移动或删除？
- [ ] AI 对文件用途和删除风险的判断是否经过人工确认？

## 自测问题

- [ ] 项目、资料、笔记、归档这四类内容分别应该放什么？
- [ ] `raw/` 和 `wiki/` 的职责有什么区别？为什么不建议直接改动 `raw/`？
- [ ] 一个混乱项目为什么适合先生成 `index.html`，再分批整理？

---

## 阅读导航

上一篇：[01-basic-principles.zh.md](01-basic-principles.zh.md)  
下一篇：[03-backup-and-sync.zh.md](03-backup-and-sync.zh.md)  
返回：[00-README.zh.md](00-README.zh.md)
