# 🌍 Earth Activity - 实时活动地球

[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Live-brightgreen?style=flat-square&logo=github)](https://fanan-uyun.github.io/earth-activity)
[![Three.js](https://img.shields.io/badge/Three.js-r160-blue?style=flat-square&logo=three.js)](https://threejs.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](LICENSE)

<p align="center">
  <a href="https://fanan-uyun.github.io/earth-activity" target="_blank">
    <img src="https://img.shields.io/badge/🔗-在线演示-00d4ff?style=for-the-badge&logo=github&logoColor=white" alt="在线演示">
  </a>
</p>

**🌐 在线访问**: https://fanan-uyun.github.io/earth-activity

一个炫酷的 **3D 实时活动地球可视化**项目，使用 Three.js 构建，展示全球实时数据流动和活动热点。

![Earth Activity Preview](./preview.svg)

## ✨ 特性

- 🌐 **3D 地球渲染** - 高清地球模型，带网格线和大陆轮廓
- 🌟 **星空背景** - 3000+ 颗星星营造宇宙氛围
- 💫 **大气层光晕** - 动态蓝色光晕效果
- 📍 **实时活动标记** - 三种类型：活跃用户、数据传输、异常活动
- 🔗 **数据流连线** - 城市间的数据流动画（带移动粒子）
- 🎨 **脉冲动画** - 标记点呼吸脉冲效果
- 📊 **实时统计** - 显示活跃用户、数据节点、连接数
- 🖱️ **交互控制** - 鼠标旋转、缩放、悬停提示

## 🚀 在线演示

🌐 **https://fanan-uyun.github.io/earth-activity**

**[👉 点击访问实时演示](https://fanan-uyun.github.io/earth-activity)**

## 🛠️ 技术栈

- [Three.js](https://threejs.org/) - 3D 渲染引擎
- [OrbitControls](https://threejs.org/docs/#examples/en/controls/OrbitControls) - 相机控制
- Custom Shaders - 大气层光晕效果
- HTML5 Canvas - 程序化纹理生成

## 📦 本地运行

```bash
# 克隆仓库
git clone https://github.com/fanan-uyun/earth-activity.git

# 进入目录
cd earth-activity

# 使用本地服务器打开（推荐）
npx serve
# 或
python3 -m http.server 8080

# 在浏览器中访问 http://localhost:8080
```

或者直接双击 `index.html` 在浏览器中打开（部分功能可能需要本地服务器）。

## 🎮 操作指南

| 操作 | 说明 |
|------|------|
| `左键拖动` | 旋转地球 |
| `滚轮` | 缩放视角 |
| `右键拖动` | 平移视角 |
| `鼠标悬停` | 查看活动点详情 |

## 🏗️ 项目结构

```
earth-activity/
├── index.html          # 主页面（包含所有代码）
├── README.md           # 项目说明
└── .github/
    └── workflows/      # GitHub Actions 配置
        └── deploy.yml  # 自动部署配置
```

## 🔧 自定义配置

### 添加更多城市

在 `index.html` 中找到 `majorCities` 数组，添加新的城市坐标：

```javascript
const majorCities = [
    {lat: 40.7128, lon: -74.0060, name: 'New York', region: 'NA'},
    {lat: 35.6762, lon: 139.6503, name: 'Tokyo', region: 'AS'},
    // 添加你的城市
    {lat: 你的纬度, lon: 你的经度, name: '城市名', region: '区域'},
];
```

### 修改活动类型颜色

```javascript
const colors = {
    active: 0x00ff88,  // 绿色 - 活跃用户
    data: 0x00d4ff,    // 蓝色 - 数据传输
    alert: 0xff3366    // 红色 - 异常活动
};
```

### 调整动画速度

```javascript
// 自动旋转速度
controls.autoRotateSpeed = 0.5;

// 脉冲动画速度
const pulseScale = 1 + Math.sin(time * 3 + i) * 0.3;

// 数据流粒子速度
conn.progress += conn.speed;
```

## 🌐 数据来源

当前版本使用模拟数据生成实时活动点。你可以接入真实数据源：

```javascript
// 示例：从 API 获取数据
async function fetchRealTimeData() {
    const response = await fetch('https://your-api.com/activities');
    const data = await response.json();
    data.forEach(point => {
        createActivityMarker(point.lat, point.lon, point.type);
    });
}
```

## 📝 更新日志

### v1.0.0 (2025-01-31)
- ✨ 初始版本发布
- 🌍 3D 地球渲染
- 📍 实时活动标记系统
- 🔗 数据流连线动画
- 📊 实时统计面板
- 🎨 大气层光晕效果

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 许可证

本项目基于 [MIT](LICENSE) 许可证开源。

## 🙏 致谢

- [Three.js](https://threejs.org/) - 强大的 3D 图形库
- [OpenClaw](https://github.com/openclaw/openclaw) - 项目生成助手

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/fanan-uyun">fanan-uyun</a>
</p>
