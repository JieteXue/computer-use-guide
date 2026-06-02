---
Title: "文件命名专题总览"
Date: 2026-06-02
Updated: 2026-06-02
Tags: [computer_use, file_naming]
Author: "Jiete XUE"
Status: draft
Language: zh
---

# 文件命名专题总览

## 这件事为什么重要

文件命名是电脑使用习惯中最基础的一层。命名清楚，文件更容易查找、分享、归档和自动化处理；命名混乱，后续整理、终端操作、跨平台同步和 Web 链接都会变麻烦。

这个专题不追求一套绝对正确的命名规则。核心原则是：**命名为了方便，不是为了服从规则**。但是在长期使用中，仍然建议保持少量稳定默认规则，避免每个文件夹都形成一套临时习惯。

## 推荐做法

- 默认使用小写英文、数字、下划线、连字符和点号。
- 同一个文件夹内保持一种命名风格。
- 需要排序的日期放在前面，使用 `YYYY-MM-DD`。
- 本地脚本、代码、数据文件优先用下划线。
- Web 资源和公开下载资源优先用连字符。
- 中文、空格和自然语言可以用于纯个人、本地、图形界面场景，但不要默认用于需要终端、脚本、URL 或跨平台共享的文件。

## 不推荐做法

- 不建议在长期保存的文件名中随意使用空格、`&`、`#`、`?`、`*`、`$` 等特殊字符。
- 不建议在一个目录中混用多套风格，例如 `My File.pdf`、`my_file.pdf`、`my-file.pdf` 同时出现。
- 不建议用 `final`、`new`、`v2` 这类含义模糊的词长期管理版本。
- 不建议在没有预览和备份的情况下批量重命名。

## 阅读路径

| 文件 | 内容 | 适合什么时候看 |
|------|------|----------------|
| [01-default-rules.zh.md](01-default-rules.zh.md) | 个人默认命名规则 | 不想纠结，直接决定文件怎么命名时 |
| [02-scenario-guide.zh.md](02-scenario-guide.zh.md) | 不同场景下的命名选择 | 在空格、下划线、连字符、中文之间做取舍时 |
| [03-special-characters.zh.md](03-special-characters.zh.md) | 特殊字符和转义规则 | 准备在终端、脚本、URL 中处理文件名时 |
| [04-batch-renaming.zh.md](04-batch-renaming.zh.md) | 批量重命名工作流 | 需要整理一批旧文件名时 |
| [10-web-link.zh.md](10-web-link.zh.md) | 外部参考链接 | 需要查看原始资料来源时 |
| [90-downloaded/README-file-name-convention.zh.md](90-downloaded/README-file-name-convention.md) | 下载保存的 Web 命名参考 | 需要对照 Web 项目命名规则时 |

## 示例

个人默认规则可以从这里开始：

```text
普通文件：YYYY-MM-DD_description.ext
项目文件：project_name_description.ext
代码脚本：snake_case.ext
Web 资源：kebab-case.ext
临时文件：tmp_description.ext
归档文件：description_YYYY-MM-DD.zip
```

如果一个目录已经很乱，不要直接批量执行重命名。建议先：

```text
1. 备份或确认可恢复
2. 预览会改成什么名字
3. 小范围测试
4. 分批重命名
5. 检查引用关系是否仍然正常
```

## 检查清单

- [ ] 这个文件是否需要长期保留？
- [ ] 文件名是否能说明内容？
- [ ] 文件名是否适合它的使用场景？
- [ ] 同一目录内命名风格是否一致？
- [ ] 批量重命名前是否已经预览和备份？

## 自测问题

- [ ] 文件命名的核心目标是什么？
- [ ] 本地脚本文件和 Web 资源为什么适合不同的分隔符？
- [ ] 批量重命名前为什么要先预览和备份？

---

## 阅读导航

上一篇：[../02-file-and-folder-management.zh.md](../02-file-and-folder-management.zh.md)  
下一篇：[01-default-rules.zh.md](01-default-rules.zh.md)  
返回：[../00-README.zh.md](../00-README.zh.md)
