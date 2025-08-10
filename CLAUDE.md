# CLAUDE.md

本文件为 Claude Code (claude.ai/code) 在此代码库中工作时提供指导。

## 项目概述

这是一个供暖管径计算器 v0.1.3 的单页面 HTML 应用程序，专为暖通空调工程师设计。该应用是包钢集团设计研究院开发的独立工具。

## 架构设计

项目由单个 HTML 文件 (`heating-pipe-calculator-v0.1.3.html`) 组成，包含：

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

## 编码习惯和约定

### JavaScript 编码规范

#### 命名约定
- **函数名**: 使用驼峰命名法 (camelCase)
  ```javascript
  function convertFlowRate()
  function getWaterProperties()
  function updateFlowDisplay()
  ```

- **常量**: 使用 SCREAMING_SNAKE_CASE
  ```javascript
  const SECONDS_PER_HOUR = 3600;
  ```

- **对象和变量**: 使用驼峰命名法
  ```javascript
  const waterProperties = [...];
  const pipeMaterials = {...};
  let currentMaterial = "steel-combo";
  ```

- **DOM 元素集合**: 使用 `dom` 对象统一管理
  ```javascript
  const dom = {
      singleModeBtn: document.getElementById('single-mode-btn'),
      batchModeBtn: document.getElementById('batch-mode-btn'),
      // ...
  };
  ```

#### 注释风格

- **多行注释**: 使用详细的块注释说明数据结构和复杂逻辑
  ```javascript
  /*
  ========================================================================
                           水的物理性质数据库
  ========================================================================
  
  包含0°C到100°C范围内水的基础物理参数：
  1. 密度 (density) - 单位：kg/m³
  2. 比热容 (specificHeat) - 单位：kJ/(kg·K) 
  3. 运动粘度 (viscosity) - 单位：m²/s
  */
  ```

- **行内注释**: 对关键变量和DOM元素提供中文说明
  ```javascript
  singleModeBtn: document.getElementById('single-mode-btn'),         // "单根管道计算" 按钮
  batchModeBtn: document.getElementById('batch-mode-btn'),           // "批量计算" 按钮  
  ```

- **函数文档**: 使用 JSDoc 格式描述参数和返回值
  ```javascript
  /**
   * Interpolates water properties (density, viscosity, specific heat) for a given temperature.
   * @param {number} temp - The temperature in Celsius.
   * @returns {{density: number, viscosity: number, specificHeat: number}} The interpolated properties.
   */
  function getWaterProperties(temp) {
      // ...
  }
  ```

#### 代码结构

- **逻辑分组**: 使用分隔符和标题组织相关代码
  ```javascript
  // === 界面状态控制元素 ===
  loadingDiv: document.getElementById('loading'),
  themeToggle: document.getElementById('theme-toggle'),
  
  // === 计算原理显示相关 ===
  principlesContent: document.getElementById('principles-content'),
  ```

- **条件判断**: 简洁的单行条件语句
  ```javascript
  if (selectedUnit === 'kgh') precision = 0;
  if (selectedUnit === 'kgs') precision = 2;
  if (flowUnitSelector && flowRateSpan) {
      // 逻辑处理
  }
  ```

### CSS 编码规范

#### CSS 变量命名
- 使用语义化的 kebab-case 命名
- 按颜色用途分类（primary, secondary, accent 等）
- 按主题模式分组（light-, dark-）

```css
:root {
    /* 主色系 */
    --primary-color: #2c3e50;        /* 主色调：深蓝灰色 */
    --secondary-color: #06b6d4;      /* 辅助色：青色 */
    --accent-color: #e74c3c;         /* 强调色：红色 */
    
    /* 状态色系 */
    --success-color: #27ae60;        /* 成功色：绿色 */
    --warning-color: #f39c12;        /* 警告色：橙色 */
    --error-color: #e74c3c;          /* 错误色：红色 */
    
    /* 浅色主题 */
    --light-bg: #f0f8f0;             /* 浅色背景 */
    --light-surface: #fbfefb;        /* 浅色表面 */
    --light-border: #d4e6d4;         /* 浅色边框 */
}
```

#### 注释规范
- 每个CSS变量都有详细的中文注释
- 说明颜色用途和使用场景
- 注释格式统一：`/* 描述：具体说明 */`

### 数据结构规范

#### 数组格式
- 每行一个对象，便于阅读和维护
- 对象属性顺序一致
- 数值精度统一

```javascript
const waterProperties = [
    { temp: 0, density: 999.84, specificHeat: 4.218, viscosity: 1.79e-6 },
    { temp: 1, density: 999.89, specificHeat: 4.215, viscosity: 1.728e-6 },
    // ...
];
```

#### 对象结构
- 使用嵌套对象组织相关数据
- 键名使用中划线连接（kebab-case）
- 保持结构一致性

```javascript
const pipeMaterials = {
    "welded-steel": { 
        name: "焊接钢管", 
        sizes: [8, 10, 15, ...],
        outerDiameters: [13.5, 15.0, 21.3, ...],
        defaultRoughness: 0.5 
    }
};
```

### 工程习惯

#### 精度控制
- 数值计算保持工程精度
- 密度保留2位小数
- 比热容保留3位小数
- 粘度使用科学计数法

#### 中英文混用
- 变量名使用英文（国际化考虑）
- 注释使用中文（便于国内工程师理解）
- 用户界面文本使用中文
- 技术文档采用中英文对照

#### 工程规范
- 遵循中国工程设计规范
- 使用公制单位系统
- 数据来源标注清楚
- 计算公式有理论依据

## 重要提醒事项

### 数据精度要求
- **水物性数据**: 必须保持高精度，经过v0.1.3版本验证，粘度误差需控制在1%以内
- **不要轻易替换数据源**: 原始工程优化数据精度优于理论计算公式
- **验证新数据**: 任何数据更新都需要与标准工程值对比验证

### 版本管理规范
- 版本号格式：`v0.x.x`
- 文件命名：`heating-pipe-calculator-v0.x.x.html`
- 所有版本引用需同步更新（标题、文件名、README等）

### Git 提交规范
- 使用表情符号前缀：
  - 🔧 功能修复
  - ⚡ 性能优化  
  - 📝 文档更新
  - 🎨 UI/样式改进
- 提交信息使用中文
- 包含详细的更新说明

### 开发原则
- **保持单文件架构**: 所有功能集中在一个HTML文件中
- **离线可用**: 不依赖在线资源（除CDN库）
- **工程导向**: 优先考虑实际工程应用需求
- **精度第一**: 计算精度优于代码美观
- **中文友好**: 面向中国工程师，注释和文档使用中文