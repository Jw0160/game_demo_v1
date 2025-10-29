@echo off
echo ========================================
echo    Snake - Avatar Edition 部署脚本
echo ========================================
echo.

echo 正在检查项目文件...
if not exist "index.html" (
    echo 错误：找不到 index.html 文件！
    pause
    exit /b 1
)

echo ✓ index.html 文件存在
echo ✓ 项目结构正确

echo.
echo 选择部署方式：
echo 1. 初始化 Git 仓库并准备推送到 GitHub
echo 2. 启动本地服务器进行测试
echo 3. 显示部署指南
echo.

set /p choice="请输入选择 (1-3): "

if "%choice%"=="1" goto git_setup
if "%choice%"=="2" goto local_server
if "%choice%"=="3" goto show_guide

echo 无效选择，退出...
pause
exit /b 1

:git_setup
echo.
echo 正在初始化 Git 仓库...
git init
if errorlevel 1 (
    echo 错误：Git 未安装或初始化失败！
    echo 请先安装 Git: https://git-scm.com/
    pause
    exit /b 1
)

echo 添加文件到 Git...
git add .
git commit -m "Initial commit - Snake Avatar Edition"

echo.
echo ========================================
echo Git 仓库已初始化！
echo.
echo 接下来的步骤：
echo 1. 在 GitHub 创建新仓库
echo 2. 复制仓库地址
echo 3. 运行以下命令：
echo    git remote add origin [你的仓库地址]
echo    git branch -M main
echo    git push -u origin main
echo 4. 在 GitHub 仓库设置中启用 Pages
echo.
echo 详细说明请查看 DEPLOYMENT.md 文件
echo ========================================
pause
exit /b 0

:local_server
echo.
echo 正在启动本地服务器...
echo 服务器地址: http://localhost:8000
echo 按 Ctrl+C 停止服务器
echo.

python -m http.server 8000 2>nul
if errorlevel 1 (
    echo Python 服务器启动失败，尝试使用 Node.js...
    npx serve . -p 8000 2>nul
    if errorlevel 1 (
        echo 无法启动服务器！
        echo 请确保安装了 Python 或 Node.js
        pause
        exit /b 1
    )
)
exit /b 0

:show_guide
echo.
echo ========================================
echo           部署指南
echo ========================================
echo.
echo GitHub Pages 部署（推荐）：
echo 1. 创建 GitHub 仓库
echo 2. 上传项目文件
echo 3. 在仓库设置中启用 Pages
echo 4. 选择 main 分支和根目录
echo.
echo 其他平台：
echo - Netlify: 拖拽文件夹到 netlify.com
echo - Vercel: 导入 GitHub 仓库到 vercel.com
echo.
echo 详细说明请查看：
echo - README.md
echo - DEPLOYMENT.md
echo ========================================
pause
exit /b 0