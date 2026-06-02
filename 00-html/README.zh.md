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

这个目录里有两类文件：

| 文件 | 是否提交到 Git | 作用 |
|------|----------------|------|
| `00-HOME.html` | 是 | 本地阅读器入口 |
| `00-docs-data.js` | 否 | 从 Markdown 自动生成的阅读数据 |

## 为什么 clone 后可能打不开内容

`00-HOME.html` 不直接复制 Markdown 正文。它读取 `00-docs-data.js`，再在浏览器里渲染。

`00-docs-data.js` 是生成文件，已经被 `.gitignore` 排除，所以别人 clone 仓库后不会自动拥有它。这是为了避免同时维护 Markdown 和生成数据两份内容。

## 本地怎么看

在仓库根目录运行：

```bash
node scripts/build-docs-data.mjs
```

然后打开：

```text
00-html/00-HOME.html
```

如果修改了任何 Markdown 文件，再运行一次 `node scripts/build-docs-data.mjs`，刷新或重新打开 HTML 页面即可。

## 常见问题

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
- [ ] 修改 Markdown 后，为什么需要重新生成 `00-docs-data.js`？

---

## 阅读导航

上一篇：[index.zh.md](../index.zh.md)  
下一篇：[00-HOME.html](00-HOME.html)  
返回：[00-README.zh.md](../00-README.zh.md)
