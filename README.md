# 供暖管径计算器 v0.1.1

<div align="center">

![GitHub stars](https://img.shields.io/github/stars/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub forks](https://img.shields.io/github/forks/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub issues](https://img.shields.io/github/issues/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub license](https://img.shields.io/github/license/sdzjoy/heating-pipe-calculator?style=for-the-badge)
![GitHub last commit](https://img.shields.io/github/last-commit/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub repo size](https://img.shields.io/github/repo-size/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)

</div>

## 项目简介

这是一个专为暖通空调工程师设计的供暖管道直径计算工具。软件基于标准的流体力学公式和工程热力学原理，能够准确计算出供暖系统中管道的最优直径，确保系统运行高效、经济。

## 主要功能

- **单根管道计算**：计算单个管道段的直径和水力参数
- **批量计算**：同时计算多个管道段，支持Excel数据导入
- **环路计算**：计算散热器环路系统的供回水管道

## 技术特点

- 基于达西-韦斯巴赫方程计算压力损失
- 使用科尔布鲁克-怀特方程计算摩擦系数
- 内置完整的水物性数据库（密度、比热、粘度等）
- 支持多种管材：钢管、塑料管、复合管等
- 符合中国工程设计规范要求
- 支持明暗主题切换
- 响应式设计，支持移动端使用

## 使用方法

1. 直接在浏览器中打开 `供暖管径计算器v0.1.1.html` 文件
2. 选择计算模式（单管/批量/环路计算）
3. 输入相关参数（温度、流量、管材等）
4. 点击计算按钮获取结果
5. 可导出计算结果为Excel文件

## 技术架构

- **前端**: 纯HTML5 + CSS3 + JavaScript
- **数学渲染**: MathJax库
- **图标**: RemixIcon库
- **数据**: 内置水物性参数和管材规格数据库

## 浏览器兼容性

支持现代浏览器：
- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## 开源协议

MIT License

## 📈 Stars 历史

<div align="center">

[![Star History Chart](https://api.star-history.com/svg?repos=sdzjoy/heating-pipe-calculator&type=Date)](https://star-history.com/#sdzjoy/heating-pipe-calculator&Date)

</div>

## 贡献

欢迎提交Issue和Pull Request来改进这个项目。