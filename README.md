# 🐍 Snake - Avatar Edition

一个现代化的贪吃蛇游戏，采用纯HTML5技术开发，支持多平台游玩。

## 🎮 在线试玩

[点击这里开始游戏](https://your-username.github.io/snake-avatar-edition/)

## ✨ 功能特性

### 🎯 核心游戏功能
- **经典贪吃蛇玩法** - 控制蛇吃食物，避免撞墙和自己
- **多难度模式** - 简单、普通、困难三种难度选择
- **分数系统** - 实时分数显示和最高分记录
- **游戏状态管理** - 开始、暂停、结束状态切换

### 🎨 视觉效果
- **双Canvas架构** - 背景和游戏分层渲染，性能优化
- **SVG游戏界面** - 矢量图形界面，支持任意缩放
- **动态视觉效果** - 彩虹蛇头、粒子效果、流星、飞船等
- **屏幕震动** - 游戏结束时的震动反馈
- **星空背景** - 动态闪烁的星空背景效果

### 📱 多平台支持
- **响应式设计** - 自适应PC和移动设备
- **多种控制方式**：
  - PC：键盘方向键 (↑↓←→)
  - 移动端：触摸滑动手势
  - 通用：屏幕虚拟按键

### 🔧 技术特点
- **纯原生技术** - HTML5 + CSS3 + JavaScript ES6+
- **零依赖** - 无需任何外部库或框架
- **高性能** - 60FPS流畅运行
- **代码生成资源** - 内置占位符图像和音效系统

## 🎮 游戏说明

### 基本操作
- **移动控制**：使用方向键或触摸滑动控制蛇的移动方向
- **暂停游戏**：按空格键或点击暂停按钮
- **重新开始**：游戏结束后点击重新开始按钮

### 游戏规则
1. 控制蛇吃掉食物来获得分数
2. 每吃一个食物，蛇身会增长一节
3. 避免撞到墙壁或蛇身
4. 游戏速度会随着分数增加而提升

### 难度设置
- **简单模式**：速度较慢，适合新手
- **普通模式**：中等速度，平衡体验
- **困难模式**：高速移动，挑战极限

## 🚀 部署指南

### GitHub Pages 部署

1. **Fork 或下载项目**
   ```bash
   git clone https://github.com/your-username/snake-avatar-edition.git
   cd snake-avatar-edition
   ```

2. **推送到GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

3. **启用GitHub Pages**
   - 进入GitHub仓库设置页面
   - 找到"Pages"选项
   - 选择"Deploy from a branch"
   - 选择"main"分支和"/ (root)"目录
   - 点击"Save"

4. **访问游戏**
   - 等待几分钟部署完成
   - 访问 `https://your-username.github.io/repository-name/`

### 本地运行

由于浏览器安全策略，建议使用本地服务器运行：

```bash
# 使用Python
python -m http.server 8000

# 使用Node.js
npx serve .

# 使用PHP
php -S localhost:8000
```

然后访问 `http://localhost:8000`

## 📁 项目结构

```
snake-avatar-edition/
├── index.html          # 主游戏文件
├── README.md          # 项目说明文档
├── .gitignore         # Git忽略文件
├── PRD.txt           # 产品需求文档
└── prompt.txt        # 开发指导文档
```

## 🛠️ 技术栈

- **HTML5** - 游戏结构和Canvas绘图
- **CSS3** - 样式设计和响应式布局
- **JavaScript ES6+** - 游戏逻辑和交互控制
- **Canvas API** - 2D图形渲染
- **SVG** - 矢量图形界面元素

## 🎯 性能优化

- **双Canvas架构** - 分离静态背景和动态游戏内容
- **对象池** - 复用粒子和效果对象
- **RAF优化** - 使用requestAnimationFrame确保流畅动画
- **事件节流** - 优化输入响应性能

## 🔧 自定义配置

游戏支持多种配置选项，可在代码中修改：

```javascript
const GAME_CONFIG = {
    CANVAS_WIDTH: 800,
    CANVAS_HEIGHT: 600,
    GRID_SIZE: 20,
    INITIAL_SPEED: 150,
    // ... 更多配置选项
};
```

## 📝 开发说明

### 添加音效资源
1. 创建 `sound/` 目录
2. 添加以下音效文件：
   - `bgm.mp3` - 背景音乐
   - `eat.mp3` - 吃食物音效
   - `choose.mp3` - 选择音效
   - `boom.mp3` - 游戏结束音效

### 添加图像资源
1. 创建 `pic/` 目录
2. 添加游戏所需的图像文件

## 🤝 贡献指南

欢迎提交Issue和Pull Request来改进游戏！

## 📄 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

## 🙏 致谢

感谢所有为这个项目做出贡献的开发者！

---

**享受游戏吧！** 🎮✨