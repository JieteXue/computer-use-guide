---
Title: "本地 HTML 阅读器说明"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, html_reader]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 本地 HTML 阅读器说明

## 这个目录是什么

`00-html/` 存放本项目的可选本地阅读界面。它适合在电脑上连续阅读 Markdown 手册，左侧是导航，右侧是渲染后的正文。

**Release 离线包是普通读者的重点入口。** 如果你只是想读这套手册，优先下载 Release 里的 `computer-use-guide-html.zip`，而不是 clone 仓库。

这个目录里有两类文件：

| 文件 | 是否提交到 Git | 作用 |
|------|----------------|------|
| `00-HOME.html` | 是 | 本地阅读器入口 |
| `00-docs-data.js` | 否 | 从 Markdown 自动生成的阅读数据 |

## 两种使用场景

| 优先级 | 场景 | 你手里有什么 | 怎么打开 | 是否需要命令行 |
|--------|------|--------------|----------|----------------|
| 推荐 | Release 离线阅读 | `computer-use-guide-html.zip` | 解压后打开 `00-HOME.html` | 不需要 |
| 维护者 | 仓库维护 | clone 下来的完整仓库 | 先生成 `00-docs-data.js`，再打开 `00-HOME.html` | 需要 |

Release 离线包里已经包含 `00-docs-data.js`，所以普通读者可以直接打开 HTML。完整仓库里不提交这个生成文件，所以维护者需要自己生成。

## 为什么 clone 后可能打不开内容

`00-HOME.html` 不直接复制 Markdown 正文。它读取 `00-docs-data.js`，再在浏览器里渲染。

`00-docs-data.js` 是生成文件，已经被 `.gitignore` 排除，所以别人 clone 仓库后不会自动拥有它。这是为了避免同时维护 Markdown 和生成数据两份内容。

## Release 下载者怎么做

如果你只是从 GitHub Releases 下载了 `computer-use-guide-html.zip`：

1. 解压 zip。
2. 打开解压后的文件夹。
3. 双击 `00-HOME.html`。

不要运行 `node scripts/build-docs-data.mjs`，因为 Release 包里没有 `scripts/` 目录，也不需要重新生成数据。

Release 包里的章节链接会在 HTML 内部跳转。指向 Markdown 源文件、脚本或维护说明的链接会跳到 GitHub 仓库，因为这些文件不在离线包里。

## 维护者怎么做

在仓库根目录运行：

```bash
node scripts/build-docs-data.mjs
```

然后打开：

```text
00-html/00-HOME.html
```

如果修改了任何 Markdown 文件，再运行一次 `node scripts/build-docs-data.mjs`，刷新或重新打开 HTML 页面即可。

## 发布者怎么做

如果要给不熟悉技术的读者发布离线包，在仓库根目录运行：

```bash
bash scripts/build-release-html.sh
```

脚本会生成：

```text
dist/computer-use-guide-html.zip
```

上传这个 zip 到 GitHub Release。不要只上传 `00-HOME.html`，因为它需要配套的 `00-docs-data.js` 才能显示内容。

Release 包只放阅读器必需文件，不放整个仓库。这样普通读者下载后更清楚：解压，打开 `00-HOME.html`，开始阅读。

## 常见问题

如果你下载的是 Release 离线包，但某些源码链接打不开，先确认它是不是指向仓库里的 Markdown 或脚本。离线包只包含阅读器必需的 HTML 和 JS，不包含整个源码树。

如果页面提示缺少阅读器数据，说明 `00-html/00-docs-data.js` 还没有生成，或者生成后被删除了。

如果左侧导航能看到，但右侧正文为空，优先重新运行：

```bash
node scripts/build-docs-data.mjs
```

如果某个链接打不开，先运行：

```bash
bash scripts/check-docs.sh
```

## 自测问题

- [ ] `00-HOME.html` 和 `00-docs-data.js` 哪一个需要提交到 Git？
- [ ] 刚 clone 仓库后，打开 HTML 前应该先运行哪条命令？
- [ ] 如果只是下载 Release 离线包，为什么不需要运行生成命令？
- [ ] 发布 Release 时，为什么不能只上传 `00-HOME.html`？
- [ ] 修改 Markdown 后，为什么需要重新生成 `00-docs-data.js`？

---

## 阅读导航

上一篇：[index.zh.md](../index.zh.md)  
下一篇：[00-HOME.html](00-HOME.html)  
返回：[00-README.zh.md](../00-README.zh.md)
