---
Title: "电脑使用引导与总结"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, guide]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 电脑使用引导与总结

## 这个仓库是什么

这个仓库是一套双语个人电脑使用手册，用来整理文件管理、备份同步、软件维护、账号安全、终端安全、Git 使用、AI 辅助工作和项目长期维护习惯。

它不是软件项目，也不是工具大全。Markdown 文件是内容源；HTML 阅读器只是本地阅读界面。

## 从哪里开始

**大多数读者建议先用 Release 离线包。** 它是这个项目面向普通读者的主要入口：下载、解压、打开 `00-HOME.html` 即可阅读，不需要 Git、不需要 Node.js、不需要命令行。

只有在你想修改、翻译、维护或二次整理这些文档时，才需要 clone 整个仓库。

| 优先级 | 你是谁 | 推荐入口 | 需要做什么 |
|--------|--------|----------|------------|
| 推荐 | 只想阅读这套手册 | Releases 里的 `computer-use-guide-html.zip` | 解压后打开 `00-HOME.html` |
| 可选 | 只想快速预览 | GitHub 页面上的 README 和 Markdown 链接 | 直接点击阅读 |
| 维护者 | 想修改、翻译或发布新版本 | clone 整个仓库 | 修改 Markdown，生成 HTML 数据，运行检查脚本 |

## 如果只是阅读

在 GitHub 上阅读时，先读当前文件，再按下面的阅读路径继续。GitHub 会直接渲染 Markdown，适合快速查看内容。

如果你下载的是 Release 里的 `computer-use-guide-html.zip`，解压后直接打开里面的 `00-HOME.html`。这个包已经包含 `00-docs-data.js`，所以不需要运行任何命令。这是推荐给普通读者的主要使用方式。

Release 离线包只保证 HTML 阅读器内部的章节跳转可用。指向 Markdown 源文件、脚本或维护文件的链接会跳到 GitHub 仓库，而不是本地文件。

## 如果要维护

如果你 clone 了整个仓库，并希望使用左右分栏的本地阅读界面，可以使用 [00-html/00-HOME.html](00-html/00-HOME.html)。这个 HTML 文件本身会提交到 Git，但它读取的 `00-html/00-docs-data.js` 是本地生成文件；刚 clone 下来时通常还不存在。

维护者本地使用步骤：

1. 在仓库根目录运行：

```bash
node scripts/build-docs-data.mjs
```

2. 再打开 [00-html/00-HOME.html](00-html/00-HOME.html)。

如果 Markdown 有更新，重新运行一次生成命令即可。更多说明见 [00-html/README.zh.md](00-html/README.zh.md)。

## 仓库结构

| 路径 | 用途 |
|------|------|
| [00-README.zh.md](00-README.zh.md) / [00-README.en.md](00-README.en.md) | 项目总览 |
| [index.zh.md](index.zh.md) / [index.en.md](index.en.md) | 完整双语阅读索引 |
| `01-...` 到 `06-...` | 主线手册章节 |
| [99-checklist.zh.md](99-checklist.zh.md) / [99-checklist.en.md](99-checklist.en.md) | 周期性检查清单 |
| [10-file-naming/](10-file-naming/00-README.zh.md) | 文件命名专题 |
| [20-git-use/](20-git-use/00-README.zh.md) | Git 与发布专题 |
| [30-ai-use/](30-ai-use/00-README.zh.md) | AI 使用专题 |
| [40-project-maintenance/](40-project-maintenance/00-README.zh.md) | 项目维护专题 |
| [00-html/](00-html/README.zh.md) | 可选的本地 HTML 阅读器 |
| [scripts/](scripts/check-docs.sh) | 文档检查和生成脚本 |
| [AGENTS.md](AGENTS.md) | 给 AI 和协作者看的维护入口 |

## 如何维护

修改 Markdown 后建议运行：

```bash
node scripts/build-docs-data.mjs
bash scripts/check-docs.sh
```

如果要做较大的结构调整，先读 [AGENTS.md](AGENTS.md)。

不要把 `00-html/00-docs-data.js` 当作正文来维护。它是从 Markdown 生成的，只应该出现在本地阅读器或 Release 离线包里。

如果要发布给不熟悉技术的读者，生成 Release 离线包：

```bash
bash scripts/build-release-html.sh
```

然后把 `dist/computer-use-guide-html.zip` 上传到 GitHub Release。这个 zip 里包含 `00-HOME.html`、`00-docs-data.js` 和简单说明，下载者解压后直接打开 `00-HOME.html`。

## 这件事为什么重要

电脑不是只用来存放文件和安装软件的工具，它也是长期学习、工作和生活资料的入口。如果没有稳定的使用习惯，问题通常不会立刻出现，而是在几个月或几年后集中暴露：文件找不到、版本分不清、软件越装越多、备份不可用、账号安全混乱、终端批量操作误删资料。

这个项目的目的不是写一套严格规定，而是整理一套可长期执行的个人电脑使用方法。规则服务于方便，而不是反过来制造负担。

现有的两个专题文件夹也是这个项目的一部分：

- `10-file-naming/`：文件命名规范，解决“文件叫什么、怎么保持兼容和可查找”的问题。
- `20-git-use/`：Git、版本、发布相关习惯，解决“项目如何记录变化、如何标记版本”的问题。
- `30-ai-use/`：AI 使用习惯，解决“什么时候找 AI、怎么给上下文、如何验证输出”的问题。
- `40-project-maintenance/`：项目维护习惯，解决“怎么长期维护这套手册、怎么让 AI 和团队协作”的问题。

## 推荐做法

- 把电脑使用分成几个基本领域：文件管理、备份同步、软件系统、安全账号、终端自动化、版本管理、定期检查。
- 每个领域只保留少量稳定规则，避免把系统设计得太复杂。
- 所有临时文件先进入统一入口，例如 `00_inbox`，再定期整理。
- 重要文件先保证可恢复，再考虑如何重命名、移动、归档。
- 对长期有效的做法写成文档，对临时经验不要急着上升为规则。
- 根目录文档写通用习惯，专题文件夹保留更细的规则和参考资料。
- 文件夹已经比较乱时，可以先让 AI 帮助生成一个本地 `index.html`，把目录结构、文件说明、整理建议和入口链接集中展示出来。
- AI 可以辅助整理、总结、生成索引和检查风险，但不能替代人工判断。
- 让 AI 长期维护本项目时，优先读取根目录 [AGENTS.md](AGENTS.md)；Codex 可同时使用 `.codex/skills/computer-use-guide/SKILL.md`。

## 不推荐做法

- 不建议把桌面、下载文件夹、截图文件夹当作长期仓库。
- 不建议为了“整洁”频繁重构目录结构。
- 不建议在没有备份的情况下进行批量移动、批量重命名、批量删除。
- 不建议安装大量作用相近的软件。
- 不建议把同步服务当作唯一备份。

## 阅读路径

建议先读根目录的通用文档，再进入专题文件夹查细节。

| 文件 | 内容 |
|------|------|
| [index.zh.md](index.zh.md) | 中文总索引 |
| [index.en.md](index.en.md) | English index |
| [01-basic-principles.zh.md](01-basic-principles.zh.md) | 电脑使用的基本原则 |
| [02-file-and-folder-management.zh.md](02-file-and-folder-management.zh.md) | 文件、文件夹、桌面、下载与截图管理 |
| [03-backup-and-sync.zh.md](03-backup-and-sync.zh.md) | 备份、同步与恢复策略 |
| [04-software-and-system.zh.md](04-software-and-system.zh.md) | 软件安装、系统维护与磁盘空间 |
| [05-security-and-accounts.zh.md](05-security-and-accounts.zh.md) | 密码、账号、下载与隐私安全 |
| [06-terminal-and-automation.zh.md](06-terminal-and-automation.zh.md) | 终端命令、批量操作与自动化脚本 |
| [99-checklist.zh.md](99-checklist.zh.md) | 每周、每月、每季度检查清单 |

## 专题模块

| 文件夹 | 内容 | 适合什么时候看 |
|--------|------|----------------|
| [10-file-naming/00-README.zh.md](10-file-naming/00-README.zh.md) | 文件命名专题说明 | 需要给文件、资料、脚本、Web 资源制定命名规则时 |
| [10-file-naming/01-default-rules.zh.md](10-file-naming/01-default-rules.zh.md) | 个人默认文件命名建议 | 需要快速决定一个具体文件怎么命名时 |
| [10-file-naming/02-scenario-guide.zh.md](10-file-naming/02-scenario-guide.zh.md) | 文件命名场景选择 | 在空格、下划线、连字符、中文之间做取舍时 |
| [10-file-naming/03-special-characters.zh.md](10-file-naming/03-special-characters.zh.md) | 特殊字符和终端转义规则 | 准备使用终端、脚本或 URL 处理文件名时 |
| [20-git-use/00-README.zh.md](20-git-use/00-README.zh.md) | Git 使用专题总览 | 需要管理项目版本、提交记录和发布版本时 |
| [20-git-use/01-daily-workflow.zh.md](20-git-use/01-daily-workflow.zh.md) | Git 日常使用流程 | 需要把项目变化记录成提交时 |
| [20-git-use/10-release/00-README.zh.md](20-git-use/10-release/00-README.zh.md) | 发布与版本专题 | 需要给项目发布版本时 |
| [30-ai-use/00-README.zh.md](30-ai-use/00-README.zh.md) | AI 使用专题总览 | 需要用 AI 辅助整理、总结、写作、代码或检查风险时 |
| [30-ai-use/03-ai-for-file-and-project-organization.zh.md](30-ai-use/03-ai-for-file-and-project-organization.zh.md) | AI 辅助文件夹与项目整理 | 需要为混乱文件夹生成 `index.html` 时 |
| [30-ai-use/06-verification-and-privacy.zh.md](30-ai-use/06-verification-and-privacy.zh.md) | 验证与隐私 | 需要处理敏感信息或检查 AI 输出时 |
| [40-project-maintenance/00-README.zh.md](40-project-maintenance/00-README.zh.md) | 项目维护专题总览 | 需要维护本手册结构、风格、导航和协作规则时 |
| [AGENTS.md](AGENTS.md) | AI 项目维护入口 | 团队成员或其他 AI 需要维护本项目时 |
| [40-project-maintenance/03-ai-maintenance-skill.zh.md](40-project-maintenance/03-ai-maintenance-skill.zh.md) | 项目级 Skill | 需要理解 `AGENTS.md` 和 Codex Skill 的关系时 |
| [40-project-maintenance/04-team-collaboration.zh.md](40-project-maintenance/04-team-collaboration.zh.md) | 团队协作 | 多人共同维护或审阅时 |

## 示例

一个简单、稳定的电脑使用流程可以是：

```text
新文件进入 00_inbox
每周整理 Desktop / Downloads / Screenshots / 00_inbox
正在推进的内容放入 10_projects
资料放入 30_resources
笔记放入 20_notes
完成或长期不用的内容放入 90_archive
重要文件进入云同步，并定期做本地备份
需要记录变化的项目使用 Git
混乱项目生成 index.html 作为临时导航页
AI 输出先验证再执行
维护本手册时按项目级 Skill 和检查清单工作
需要总览时从 index.zh.md / index.en.md 进入
```

## 检查清单

- [ ] 是否知道新文件应该先放在哪里？
- [ ] 是否有稳定的项目、笔记、资料、归档目录？
- [ ] 是否区分了同步和备份？
- [ ] 是否知道哪些命令和批量操作需要先预览？
- [ ] 是否知道哪些项目需要使用 Git 记录版本？
- [ ] 是否有特别混乱的项目需要先生成 `index.html` 辅助梳理？
- [ ] 是否知道 AI 输出需要验证，不能直接当作最终结论？
- [ ] 是否知道本项目有项目级 Skill 和维护专题？
- [ ] 是否有固定的每周、每月检查习惯？

## 自测问题

- [ ] 这个手册把电脑使用分成了哪些主要领域？
- [ ] `10-file-naming/`、`20-git-use/`、`30-ai-use/`、`40-project-maintenance/` 分别解决什么问题？
- [ ] 为什么这里强调 AI 可以辅助判断，但不能替代人工判断？

---

## 阅读导航

上一篇：无  
下一篇：[01-basic-principles.zh.md](01-basic-principles.zh.md)  
返回：当前总览
