---
Title: "批量重命名工作流"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming, terminal]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 批量重命名工作流

## 这件事为什么重要

批量重命名可以快速整理混乱文件，也可以快速制造更大的混乱。真正危险的不是 `mv` 本身，而是没有备份、没有预览、没有限定目录、没有理解替换规则。

## 推荐做法

批量重命名建议遵循这个顺序：

```text
1. 限定一个小目录
2. 确认备份或可恢复
3. 先 dry-run 预览
4. 小范围测试
5. 再执行实际重命名
6. 检查文件引用和排序
```

如果文件夹特别混乱，可以先让 AI 生成本地 `index.html`，理解目录结构后再决定是否重命名。

## 不推荐做法

- 不建议直接对整个家目录、桌面、下载目录或云同步根目录执行批量重命名。
- 不建议在不理解替换规则的情况下复制命令运行。
- 不建议跳过 dry-run。
- 不建议一次性处理多个不同类型的目录。

## 示例

这个预览命令只显示会发生什么，不会修改文件：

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

这组规则会做三件事：

```text
", " 变成 "-"
". " 变成 "_"
" " 变成 "_"
```

## 检查清单

- [ ] 是否只在明确的小目录中运行？
- [ ] 是否已经备份或确认可恢复？
- [ ] 是否先运行 dry-run？
- [ ] 是否看懂每条替换规则？
- [ ] 是否避免对云同步根目录直接操作？

## 自测问题

- [ ] 批量重命名的安全顺序是什么？
- [ ] dry-run 命令应该告诉你什么信息？
- [ ] 为什么不建议直接在家目录、下载目录或云同步根目录里运行批量重命名？

---

## 阅读导航

上一篇：[03-special-characters.zh.md](03-special-characters.zh.md)  
下一篇：[10-web-link.zh.md](10-web-link.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
