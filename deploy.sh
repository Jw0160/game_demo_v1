#!/bin/bash

echo "========================================"
echo "   Snake - Avatar Edition 部署脚本"
echo "========================================"
echo

# 检查项目文件
echo "正在检查项目文件..."
if [ ! -f "index.html" ]; then
    echo "错误：找不到 index.html 文件！"
    exit 1
fi

echo "✓ index.html 文件存在"
echo "✓ 项目结构正确"

echo
echo "选择部署方式："
echo "1. 初始化 Git 仓库并准备推送到 GitHub"
echo "2. 启动本地服务器进行测试"
echo "3. 显示部署指南"
echo

read -p "请输入选择 (1-3): " choice

case $choice in
    1)
        echo
        echo "正在初始化 Git 仓库..."
        
        # 检查 Git 是否安装
        if ! command -v git &> /dev/null; then
            echo "错误：Git 未安装！"
            echo "请先安装 Git: https://git-scm.com/"
            exit 1
        fi
        
        git init
        echo "添加文件到 Git..."
        git add .
        git commit -m "Initial commit - Snake Avatar Edition"
        
        echo
        echo "========================================"
        echo "Git 仓库已初始化！"
        echo
        echo "接下来的步骤："
        echo "1. 在 GitHub 创建新仓库"
        echo "2. 复制仓库地址"
        echo "3. 运行以下命令："
        echo "   git remote add origin [你的仓库地址]"
        echo "   git branch -M main"
        echo "   git push -u origin main"
        echo "4. 在 GitHub 仓库设置中启用 Pages"
        echo
        echo "详细说明请查看 DEPLOYMENT.md 文件"
        echo "========================================"
        ;;
        
    2)
        echo
        echo "正在启动本地服务器..."
        echo "服务器地址: http://localhost:8000"
        echo "按 Ctrl+C 停止服务器"
        echo
        
        # 尝试使用 Python
        if command -v python3 &> /dev/null; then
            python3 -m http.server 8000
        elif command -v python &> /dev/null; then
            python -m http.server 8000
        # 尝试使用 Node.js
        elif command -v npx &> /dev/null; then
            npx serve . -p 8000
        # 尝试使用 PHP
        elif command -v php &> /dev/null; then
            php -S localhost:8000
        else
            echo "无法启动服务器！"
            echo "请确保安装了 Python、Node.js 或 PHP"
            exit 1
        fi
        ;;
        
    3)
        echo
        echo "========================================"
        echo "           部署指南"
        echo "========================================"
        echo
        echo "GitHub Pages 部署（推荐）："
        echo "1. 创建 GitHub 仓库"
        echo "2. 上传项目文件"
        echo "3. 在仓库设置中启用 Pages"
        echo "4. 选择 main 分支和根目录"
        echo
        echo "其他平台："
        echo "- Netlify: 拖拽文件夹到 netlify.com"
        echo "- Vercel: 导入 GitHub 仓库到 vercel.com"
        echo
        echo "详细说明请查看："
        echo "- README.md"
        echo "- DEPLOYMENT.md"
        echo "========================================"
        ;;
        
    *)
        echo "无效选择，退出..."
        exit 1
        ;;
esac