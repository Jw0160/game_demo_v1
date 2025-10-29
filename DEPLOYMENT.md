# 🚀 部署指南

本文档详细说明如何将Snake - Avatar Edition游戏部署到各种平台。

## 📋 部署前准备

### 项目特点
- ✅ 纯静态HTML5游戏
- ✅ 无需构建过程
- ✅ 零外部依赖
- ✅ 支持所有现代浏览器

### 文件结构检查
确保项目包含以下文件：
```
snake-avatar-edition/
├── index.html          # 主游戏文件（必需）
├── README.md          # 项目说明
├── .gitignore         # Git忽略文件
└── DEPLOYMENT.md      # 本部署指南
```

## 🌐 GitHub Pages 部署（推荐）

### 方法一：通过GitHub网页界面

1. **创建GitHub仓库**
   - 登录GitHub
   - 点击"New repository"
   - 仓库名建议：`snake-avatar-edition`
   - 设置为Public（免费用户必需）
   - 不要初始化README（我们已有）

2. **上传文件**
   - 点击"uploading an existing file"
   - 拖拽所有项目文件到页面
   - 提交信息：`Initial commit - Snake Avatar Edition`
   - 点击"Commit changes"

3. **启用GitHub Pages**
   - 进入仓库设置（Settings）
   - 滚动到"Pages"部分
   - Source选择"Deploy from a branch"
   - Branch选择"main"
   - Folder选择"/ (root)"
   - 点击"Save"

4. **访问游戏**
   - 等待2-5分钟部署完成
   - 访问：`https://your-username.github.io/snake-avatar-edition/`

### 方法二：通过Git命令行

```bash
# 1. 初始化Git仓库
git init

# 2. 添加所有文件
git add .

# 3. 提交文件
git commit -m "Initial commit - Snake Avatar Edition"

# 4. 添加远程仓库（替换为你的仓库地址）
git remote add origin https://github.com/your-username/snake-avatar-edition.git

# 5. 推送到GitHub
git branch -M main
git push -u origin main
```

然后按照方法一的步骤3-4启用GitHub Pages。

## 🌍 其他部署平台

### Netlify 部署

1. **拖拽部署**
   - 访问 [netlify.com](https://netlify.com)
   - 注册/登录账户
   - 将项目文件夹拖拽到部署区域
   - 自动生成访问链接

2. **Git集成部署**
   - 连接GitHub仓库
   - 选择分支：main
   - 构建命令：留空
   - 发布目录：留空（根目录）
   - 点击"Deploy site"

### Vercel 部署

1. **导入项目**
   - 访问 [vercel.com](https://vercel.com)
   - 点击"New Project"
   - 导入GitHub仓库
   - 框架预设：Other
   - 构建命令：留空
   - 输出目录：留空
   - 点击"Deploy"

### Firebase Hosting

```bash
# 1. 安装Firebase CLI
npm install -g firebase-tools

# 2. 登录Firebase
firebase login

# 3. 初始化项目
firebase init hosting

# 4. 配置选项
# - 选择或创建Firebase项目
# - Public directory: . (当前目录)
# - Single-page app: No
# - 不要覆盖index.html

# 5. 部署
firebase deploy
```

## 🖥️ 本地测试

### 使用Python（推荐）
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000
```

### 使用Node.js
```bash
# 安装serve
npm install -g serve

# 启动服务器
serve . -p 8000
```

### 使用PHP
```bash
php -S localhost:8000
```

### 使用Live Server（VS Code扩展）
1. 安装Live Server扩展
2. 右键index.html
3. 选择"Open with Live Server"

## 🔧 自定义域名配置

### GitHub Pages自定义域名

1. **添加CNAME文件**
   ```bash
   echo "yourdomain.com" > CNAME
   git add CNAME
   git commit -m "Add custom domain"
   git push
   ```

2. **DNS配置**
   - A记录指向GitHub Pages IP：
     - 185.199.108.153
     - 185.199.109.153
     - 185.199.110.153
     - 185.199.111.153
   - 或CNAME记录指向：your-username.github.io

3. **启用HTTPS**
   - 在仓库设置中勾选"Enforce HTTPS"

## 📱 移动端优化验证

部署后请测试以下功能：

### 触摸控制
- ✅ 滑动手势控制方向
- ✅ 虚拟按键响应
- ✅ 屏幕旋转适配

### 性能检查
- ✅ 60FPS流畅运行
- ✅ 快速加载（<2秒）
- ✅ 内存使用合理

### 兼容性测试
- ✅ iOS Safari
- ✅ Android Chrome
- ✅ 各种屏幕尺寸

## 🐛 常见问题解决

### 问题1：页面显示404
**原因**：文件路径错误或GitHub Pages未启用
**解决**：
- 检查仓库是否为Public
- 确认GitHub Pages已启用
- 检查文件名是否为index.html

### 问题2：游戏无法加载
**原因**：浏览器缓存或CORS问题
**解决**：
- 清除浏览器缓存
- 使用无痕模式测试
- 检查浏览器控制台错误

### 问题3：移动端控制失效
**原因**：触摸事件未正确绑定
**解决**：
- 确保使用HTTPS访问
- 检查viewport设置
- 测试不同浏览器

### 问题4：部署后样式错误
**原因**：相对路径问题
**解决**：
- 检查CSS和JS引用路径
- 确保所有资源使用相对路径
- 验证文件编码为UTF-8

## 📊 部署后监控

### 性能监控
- 使用Google PageSpeed Insights检查性能
- 监控Core Web Vitals指标
- 定期检查移动端体验

### 访问统计
- 集成Google Analytics（可选）
- 监控用户行为和游戏完成率
- 收集用户反馈

## 🔄 更新部署

### GitHub Pages更新
```bash
# 修改代码后
git add .
git commit -m "Update game features"
git push origin main
# GitHub Pages会自动重新部署
```

### 其他平台更新
- Netlify：推送到Git仓库自动部署
- Vercel：推送到Git仓库自动部署
- Firebase：运行`firebase deploy`

## 📞 技术支持

如果遇到部署问题：

1. **检查浏览器控制台**：查看错误信息
2. **验证文件完整性**：确保所有文件都已上传
3. **测试本地运行**：先在本地确认游戏正常
4. **查看平台文档**：参考各平台的官方部署指南

---

**祝您部署成功！** 🎉

如有问题，欢迎提交Issue或联系开发者。