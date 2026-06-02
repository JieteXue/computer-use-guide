---
Title: "电脑使用手册"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, guide]
Author: "Jiete XUE"
Status: draft
Language: zh
---

<div align="center">

# 电脑使用手册

**一套双语个人电脑使用手册，整理文件管理、备份同步、账号安全、终端安全、Git、AI 辅助工作和项目长期维护习惯。**

[中文](00-README.zh.md) | [English](00-README.en.md) | [阅读索引](index.zh.md) | [离线 Release](https://github.com/JieteXue/computer-use-guide/releases) | [License](LICENSE)

![Docs](https://img.shields.io/badge/docs-Markdown-2563eb)
![Languages](https://img.shields.io/badge/language-中文%20%7C%20English-0f766e)
![Offline](https://img.shields.io/badge/offline-HTML%20reader-7c3aed)
![Release](https://img.shields.io/github/v/release/JieteXue/computer-use-guide?label=release)
![License](https://img.shields.io/badge/license-MIT-111827)
![Status](https://img.shields.io/badge/status-draft-f59e0b)

</div>

## 项目概览

这个仓库是一套实用的电脑使用指南，不是软件项目，也不是工具大全。它关注的是长期可执行的使用习惯：

- 让文件、笔记、资料和归档更容易找到；
- 区分同步和真正的备份；
- 降低软件、账号、下载和隐私风险；
- 更谨慎地使用终端命令和批量操作；
- 对需要记录变化的项目使用 Git；
- 把 AI 用在整理、写作、检查和项目维护中，但不让 AI 代替人工判断。

Markdown 文件是内容源。HTML 阅读器只是从 Markdown 生成的本地阅读界面。

## 快速开始

### 推荐：下载离线 Release 阅读

这是大多数读者的主要入口。

1. 打开 [Releases](https://github.com/JieteXue/computer-use-guide/releases)。
2. 下载 `computer-use-guide-html.zip`。
3. 解压。
4. 打开 `00-HOME.html`。

不需要 Git，不需要 Node.js，不需要命令行，也不需要 clone 仓库。

Release 包只包含阅读所需文件。HTML 阅读器内部章节跳转可用；指向源码的链接可能会打开这个 GitHub 仓库。

### 在 GitHub 上预览

如果只是快速看看内容，可以直接阅读 GitHub 上的 Markdown：

- [中文索引](index.zh.md)
- [English index](index.en.md)
- [基本原则](01-basic-principles.zh.md)
- [检查清单](99-checklist.zh.md)

### 维护或修改文档

只有在你想修改、翻译、维护或发布新版本时，才需要 clone 整个仓库。

```bash
git clone https://github.com/JieteXue/computer-use-guide.git
cd computer-use-guide
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

生成离线 Release 包：

```bash
bash scripts/build-release-html.sh
```

然后把 `dist/computer-use-guide-html.zip` 上传到 GitHub Release。

## 许可证

本项目使用 [MIT License](LICENSE)。

## 功能特点

- **双语文档**：中文和英文文件明确使用 `.zh.md` / `.en.md` 后缀。
- **离线优先阅读**：Release zip 下载后可直接本地打开，不需要额外配置。
- **连续阅读导航**：Markdown 页面带有上一篇、下一篇、返回链接。
- **专题模块**：文件命名、Git 使用、AI 使用、项目维护分成编号文件夹。
- **AI 协作友好**：[AGENTS.md](AGENTS.md) 给团队成员和 AI 助手提供项目级维护入口。
- **生成式阅读数据**：`00-html/00-docs-data.js` 从 Markdown 生成，并被 Git 忽略。

## 仓库结构

| 路径 | 用途 |
|------|------|
| [00-README.zh.md](00-README.zh.md) / [00-README.en.md](00-README.en.md) | 项目总览 |
| [index.zh.md](index.zh.md) / [index.en.md](index.en.md) | 完整阅读索引 |
| `01-...` 到 `06-...` | 主线手册章节 |
| [99-checklist.zh.md](99-checklist.zh.md) / [99-checklist.en.md](99-checklist.en.md) | 周期性检查清单 |
| [10-file-naming/](10-file-naming/00-README.zh.md) | 文件命名专题 |
| [20-git-use/](20-git-use/00-README.zh.md) | Git 与发布专题 |
| [30-ai-use/](30-ai-use/00-README.zh.md) | AI 使用专题 |
| [40-project-maintenance/](40-project-maintenance/00-README.zh.md) | 项目维护专题 |
| [00-html/](00-html/README.zh.md) | 本地 HTML 阅读器 |
| [scripts/](scripts/check-docs.sh) | 检查和构建脚本 |
| [AGENTS.md](AGENTS.md) | 给协作者和 AI 助手看的维护入口 |

## 阅读路径

| 顺序 | 章节 |
|------|------|
| 0 | [阅读索引](index.zh.md) |
| 1 | [基本原则](01-basic-principles.zh.md) |
| 2 | [文件与文件夹管理](02-file-and-folder-management.zh.md) |
| 3 | [备份与同步](03-backup-and-sync.zh.md) |
| 4 | [软件与系统维护](04-software-and-system.zh.md) |
| 5 | [安全与账号](05-security-and-accounts.zh.md) |
| 6 | [终端与自动化](06-terminal-and-automation.zh.md) |
| 7 | [检查清单](99-checklist.zh.md) |

## 专题模块

| 专题 | 入口 |
|------|------|
| 文件命名 | [10-file-naming/00-README.zh.md](10-file-naming/00-README.zh.md) |
| Git 使用 | [20-git-use/00-README.zh.md](20-git-use/00-README.zh.md) |
| AI 使用 | [30-ai-use/00-README.zh.md](30-ai-use/00-README.zh.md) |
| 项目维护 | [40-project-maintenance/00-README.zh.md](40-project-maintenance/00-README.zh.md) |

## 维护说明

修改 Markdown 后运行：

```bash
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

不要直接编辑 `00-html/00-docs-data.js`。它是从 Markdown 生成的，只应该出现在本地构建或 Release 包里。

做较大的结构调整前，先读 [AGENTS.md](AGENTS.md)。

## 自测问题

- [ ] 普通读者推荐从哪个入口开始？
- [ ] 哪个文件是生成文件，不应该直接编辑？
- [ ] 哪条命令用于生成离线 Release 包？

---

## 阅读导航

上一篇：无  
下一篇：[01-basic-principles.zh.md](01-basic-principles.zh.md)  
返回：当前总览
