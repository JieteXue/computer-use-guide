#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
package_name="computer-use-guide-html"
dist_dir="$root/dist"
package_dir="$dist_dir/$package_name"
zip_path="$dist_dir/$package_name.zip"

cd "$root"

node scripts/build-docs-data.mjs

rm -rf "$package_dir" "$zip_path"
mkdir -p "$package_dir"

cp 00-html/00-HOME.html "$package_dir/00-HOME.html"
cp 00-html/00-docs-data.js "$package_dir/00-docs-data.js"
cp LICENSE "$package_dir/LICENSE"

cat > "$package_dir/README.txt" <<'EOF'
Computer Use Guide - Offline HTML Reader

English:
This Release package is the recommended way to read the guide offline.

1. Open this folder.
2. Double-click 00-HOME.html.
3. Read with the left navigation and language switch.

No Node.js, command line, or repository clone is required.

Only the HTML reader files are included in this Release package. Links to source Markdown files, scripts, or maintenance notes may open the GitHub repository.

License: MIT. See LICENSE in this folder.

中文：
这个 Release 包是推荐的离线阅读方式。

1. 打开这个文件夹。
2. 双击 00-HOME.html。
3. 使用左侧导航和语言切换阅读。

不需要安装 Node.js，不需要使用命令行，也不需要 clone 仓库。

这个 Release 包只包含 HTML 阅读器需要的文件。指向 Markdown 源文件、脚本或维护说明的链接可能会打开 GitHub 仓库。

许可证：MIT。见本文件夹中的 LICENSE。
EOF

(
  cd "$dist_dir"
  zip -r "$zip_path" "$package_name"
)

echo "Built $zip_path"
