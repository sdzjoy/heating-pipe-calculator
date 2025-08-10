# CLAUDE.md

本文件为 Claude Code (claude.ai/code) 在此代码库中工作时提供指导。

## 项目概述

这是一个供暖管径计算器 v0.1.1 的单页面 HTML 应用程序，专为暖通空调工程师设计。该应用是包钢集团设计研究院开发的独立工具。

## 架构设计

项目由单个 HTML 文件 (`供暖管径计算器v0.1.1.html`) 组成，包含：

- **前端界面**: HTML5 结合嵌入式 CSS 和 JavaScript
- **样式设计**: 现代 CSS3 使用 CSS 变量实现主题切换（支持明暗模式）
- **数学公式**: MathJax 库用于渲染数学公式
- **图标系统**: RemixIcon 图标库提供 UI 图标
- **数据结构**: 内置水物性参数和管材数据库
- **计算引擎**: JavaScript 函数实现流体力学方程计算

## 核心组件

### 主要计算函数
- 基于温度的水物性参数计算
- 使用达西-韦斯巴赫方程进行管径优化
- 使用科尔布鲁克-怀特方程计算摩擦系数
- 不同单位间的流量转换 (m³/h, kg/s 等)

### 主要计算模式
- 单管计算 (`singleResultDisplayed` 标志管理显示状态)
- 批量计算及数据导入功能
- 散热器环路供回水管道计算

### 数据管理
- `waterProperties` 数组: 包含温度相关的水物性参数
- `pipeMaterials` 对象: 定义不同管材的粗糙度值
- `designParameters` 对象: 存储标准设计参数和限值
- `calculationFormulas` 数组: 包含用于显示的数学公式

### 状态管理
- `currentMaterial`: 跟踪选定的管材类型
- `currentDatabaseData`: 存储导入的计算数据
- `currentFlowRate`: 管理流量计算值

## 开发说明

这是一个自包含的应用程序，无需构建流程、测试框架或外部依赖项（除了通过 CDN 加载的 MathJax 和 RemixIcon 库）。所有功能都嵌入在单个 HTML 文件中。

应用程序使用现代 JavaScript 特性和 CSS Grid/Flexbox 实现响应式布局。数学计算遵循中国工程设计规范，全程使用公制单位。