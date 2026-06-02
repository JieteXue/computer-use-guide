---
Title: "终端与自动化"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, terminal, automation]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 终端与自动化

## 这件事为什么重要

终端和脚本可以极大提高效率，也可以在几秒钟内造成大范围错误。风险通常来自批量操作：递归删除、批量移动、批量重命名、权限修改、对错误目录执行命令。使用终端的核心原则是先确认范围，再预览结果，最后执行。

## 推荐做法

### 先确认当前位置

执行批量命令前，建议先看当前目录和目标文件：

```bash
pwd
ls
```

如果命令会影响子目录，先确认目标目录不是家目录、根目录、云同步根目录或其他大范围目录。

### 批量操作先 dry-run

能预览的命令先预览。比如批量重命名前，先输出旧名字和新名字，而不是直接 `mv`。

### 单独对待高风险命令

这些命令需要格外谨慎：

```text
rm       删除文件
mv       移动或重命名文件
find     递归查找，常与删除或移动结合
chmod    修改权限
chown    修改所有者
sudo     以管理员权限执行
```

看到这些命令时，建议先确认三个问题：

```text
影响范围是什么？
能否撤销？
是否已经备份？
```

### 保存可复用脚本

经常使用的命令建议保存成脚本，并写清楚用途、适用目录和风险。不要每次从网页或聊天记录里复制未知命令直接执行。

### AI 生成命令也要先验证

AI 可以帮助解释命令、生成脚本和设计 dry-run，但不能替代自己确认风险。AI 生成的命令必须先解释、预览、小范围测试，再考虑执行。更完整的做法可以参考 [30-ai-use/05-ai-for-code-terminal-and-automation.zh.md](30-ai-use/05-ai-for-code-terminal-and-automation.zh.md)。

### 把 Git 作为项目自动化的一部分

Git 不只是程序员工具，也可以用于记录长期项目的变化。涉及论文、文档、代码、配置、脚本、网站等内容时，可以参考 [20-git-use/00-README.zh.md](20-git-use/00-README.zh.md) 和 [20-git-use/01-daily-workflow.zh.md](20-git-use/01-daily-workflow.zh.md)，把提交记录、版本号和发布习惯纳入电脑使用流程。

## 不推荐做法

- 不建议复制不理解的命令直接运行。
- 不建议在没有预览的情况下批量重命名。
- 不建议对整个家目录运行递归删除或移动命令。
- 不建议随意使用 `sudo`。
- 不建议在云同步目录中做不确定的大范围批量操作。
- 不建议把需要长期追踪变化的项目只靠文件名里的 `final_v2_new` 管理。
- 不建议直接运行 AI 生成但自己没有理解的命令。

## 示例

### 批量重命名前先预览

这个命令只显示会发生什么，不会修改文件：

```bash
find . -depth -name "*" | while read f; do
    oldname=$(basename "$f")
    newname=$(echo "$oldname" | sed 's/, /-/g' | sed 's/\. /_/g' | sed 's/ /_/g')
    if [ "$oldname" != "$newname" ]; then
        echo "$f -> $(dirname "$f")/$newname"
    fi
done
```

确认结果符合预期后，再执行实际重命名：

```bash
find . -depth -name "*" | while read f; do
    oldname=$(basename "$f")
    dir=$(dirname "$f")
    newname=$(echo "$oldname" | sed 's/, /-/g' | sed 's/\. /_/g' | sed 's/ /_/g')

    if [ "$oldname" != "$newname" ]; then
        mv "$dir/$oldname" "$dir/$newname"
    fi
done
```

这个脚本来自文件命名专题的实践建议，适合在明确的小目录中使用，不适合直接对整个电脑运行。

### 使用 Git 管理长期项目

对于需要追踪修改历史的项目，推荐的基本节奏是：

```bash
git status
git add .
git commit -m "describe the change"
```

发布版本时，可以再参考 [20-git-use/10-release/00-README.zh.md](20-git-use/10-release/00-README.zh.md) 和 `20-git-use/10-release/10-semantic-versioning/` 中的语义化版本资料。

## 检查清单

- [ ] 执行命令前是否确认了当前目录？
- [ ] 批量操作是否先 dry-run？
- [ ] 是否理解命令中的每一部分？
- [ ] 是否避免在大范围目录中执行危险命令？
- [ ] 使用 `rm`、`mv`、`find`、`chmod`、`sudo` 前是否确认了备份和影响范围？
- [ ] 长期项目是否用 Git 记录了关键变化？
- [ ] AI 生成的命令是否已经解释、预览并小范围测试？

## 自测问题

- [ ] 执行批量命令前为什么要先运行 `pwd` 和 `ls`？
- [ ] `rm`、`mv`、`find`、`chmod`、`sudo` 分别危险在哪里？
- [ ] AI 生成的命令为什么必须先解释、dry-run、小范围测试？

---

## 阅读导航

上一篇：[05-security-and-accounts.zh.md](05-security-and-accounts.zh.md)  
下一篇：[99-checklist.zh.md](99-checklist.zh.md)  
返回：[00-README.zh.md](00-README.zh.md)
