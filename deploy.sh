#!/bin/bash
# 部署脚本

echo "🌍 Earth Activity 部署脚本"
echo ""
echo "请先在 https://github.com/new 创建仓库:"
echo "  - Repository name: earth-activity"
echo "  - 选择 Public"
echo "  - 点击 Create repository"
echo ""
read -p "创建完成后按回车继续..."
echo ""

# 检查远程仓库
if git remote get-url origin >/dev/null 2>&1; then
    echo "✓ 远程仓库已配置"
else
    echo "请粘贴你的仓库地址（格式: https://github.com/USERNAME/earth-activity.git）:"
    read repo_url
    git remote add origin "$repo_url"
    echo "✓ 远程仓库已添加"
fi

# 推送代码
echo "📤 正在推送代码..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码推送成功！"
    echo ""
    echo "下一步：启用 GitHub Pages"
    echo "1. 打开 https://github.com/$(git remote get-url origin | sed 's/.*github.com\///; s/\.git$//')/settings/pages"
    echo "2. Source 选择 GitHub Actions"
    echo "3. 等待部署完成"
else
    echo "❌ 推送失败，请检查仓库是否已创建"
fi
