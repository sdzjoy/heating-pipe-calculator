# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

这是一个热水供暖管径计算器的单页面 HTML 应用程序，专为暖通空调工程师设计。当前版本为 v0.1.7，是包钢集团设计研究院开发的专业工程计算工具。

## 常用命令

### 版本发布命令

```powershell
# PowerShell 发布脚本（推荐）
.\release.ps1 -Version "0.1.8" -Message "新功能：添加XXX支持"

# 批处理发布脚本
.\release.bat
# 然后按提示输入版本号和描述
```

### 开发测试命令

```bash
# 在浏览器中打开当前版本进行测试
start heating-pipe-calculator-v*.html

# 查看项目状态
git status
git log --oneline -5

# 性能测试（在浏览器开发者控制台执行）
testWaterPropsPerformance()          # 水物性插值性能测试
testBatchCalculationPerformance()    # 批量计算性能测试
getCacheStats()                      # 查看缓存状态
```

### Git 版本管理

```bash
# 查看所有版本标签
git tag -l

# 查看特定版本详情
git show v0.1.7

# 推送标签触发自动发布
git push origin v0.1.7
```

## 架构设计

### 核心架构
项目采用单文件架构，当前文件为 `heating-pipe-calculator-v0.1.7.html`，包含：

- **前端界面**: HTML5 + 嵌入式 CSS + JavaScript
- **样式系统**: CSS 变量实现的明暗主题切换
- **数学渲染**: MathJax 库渲染流体力学公式
- **图标系统**: RemixIcon 提供现代化图标
- **计算引擎**: 高性能 JavaScript 计算核心
- **数据系统**: 内置工程级水物性和管材数据库

### 性能优化架构
- **高性能插值**: LRU缓存 + 二分查找的水物性插值算法（90%性能提升）
- **预计算系统**: 启动时预计算常用温度的水物性参数
- **缓存管理**: 100条目LRU缓存，自动内存管理

### 计算模式架构
- **单管计算**: 单根管道的直径和水力参数计算
- **批量计算**: 多管段并行计算，支持Excel数据导入
- **环路计算**: 散热器环路供回水管道完整计算

## 关键组件和数据结构

### 核心计算函数
- `getWaterProperties(temp)`: 高性能水物性插值（带LRU缓存）
- `calculateForOneLoad()`: 单管计算核心算法
- `handleBatchCalculation()`: 批量计算处理
- `handleLoopCalculation()`: 环路计算处理

### 数据管理
- `waterProperties`: 0-100°C高精度水物性数据库（密度、比热、粘度）
- `pipeMaterials`: 管材数据库（钢管、塑料管、复合管等）
- `designParameters`: 工程设计标准参数和限值
- `calculationFormulas`: 数学公式数据用于 MathJax 渲染

### 状态管理
- `currentMaterial`: 当前选中的管材类型
- `waterPropsCache`: LRU缓存系统（Map结构）
- `singleResultDisplayed`: 单管计算结果显示状态
- `dom`: 统一DOM元素管理对象

### 性能监控
- `performanceMonitor`: 实时性能统计
- `testWaterPropsPerformance()`: 性能基准测试
- `getCacheStats()`: 缓存效率分析

## 版本管理系统

### 自动化发布流程
1. **开发完成** → 功能测试和验证
2. **运行发布脚本** → `.\release.ps1 -Version "x.y.z" -Message "描述"`
3. **自动执行** → 版本号更新、文件重命名、Git提交、标签创建、推送
4. **GitHub Actions** → 自动创建Release、生成变更日志、上传文件

### 版本规范
- **版本格式**: `v0.x.x` （遵循语义化版本）
- **文件命名**: `heating-pipe-calculator-v0.x.x.html`
- **标签规范**: 带注释的Git标签，包含详细更新说明
- **发布规范**: 表情符号前缀提交消息（🚀🔧⚡📝🎨等）

## 文档结构

### 完整文档系统
- `docs/版本发布指南.md`: 详细的版本管理和发布流程
- `docs/水物性插值算法优化报告.md`: 性能优化技术详情和测试结果
- `docs/claude-code-中文文档.md`: Claude Code 完整中文使用手册
- `docs/项目优化建议.md`: 后续功能扩展和改进建议
- `docs/Tags与Releases区别详解.md`: Git版本管理概念说明

### 技术文档
- `README.md`: 项目介绍、下载链接、特性说明
- `release.ps1/release.bat`: 自动化发布脚本
- `.gitignore`: Git忽略规则配置

## 编码规范

### JavaScript 命名约定
- **函数**: camelCase (`getWaterProperties`, `handleCalculation`)
- **常量**: SCREAMING_SNAKE_CASE (`CACHE_SIZE`, `TEMP_MIN`)
- **DOM集合**: 统一使用 `dom` 对象管理
- **私有函数**: 下划线前缀 (`_validateInput`)

### 注释规范
- **数据结构**: 详细的块注释说明用途和格式
- **算法逻辑**: JSDoc格式函数文档，包含参数和返回值类型
- **性能关键**: 标注性能优化和缓存机制
- **工程说明**: 中文注释解释工程背景和规范依据

### CSS 架构
- **CSS变量**: 语义化命名，按主题分组（light-, dark-）
- **响应式**: Mobile-first设计，渐进增强
- **主题系统**: 通过CSS变量实现明暗主题无缝切换

## 工程要求

### 数据精度控制
- **水物性数据**: 保持工程级精度，粘度误差<1%
- **计算精度**: 密度2位小数，比热3位小数，粘度科学计数法
- **数据来源**: 所有工程数据需有明确来源和验证

### 性能基准
- **启动性能**: 预计算完成时间<100ms
- **计算响应**: 单次插值<1ms，批量计算<50ms
- **内存使用**: 缓存内存占用<10KB
- **缓存效率**: 常用场景缓存命中率>70%

### 兼容性要求
- **浏览器**: Chrome 60+, Firefox 55+, Safari 12+, Edge 79+
- **设备**: 响应式设计，支持桌面端和移动端
- **离线**: 完全离线可用（除CDN资源）

## 重要约束

### 架构约束
- **单文件原则**: 保持所有功能在单HTML文件中
- **自包含**: 除CDN库外不依赖外部资源
- **向后兼容**: 新功能不能破坏现有计算结果

### 数据约束
- **不可随意替换**: 水物性数据经过工程验证，不可轻易替换
- **精度优先**: 计算精度优于代码美观
- **单位统一**: 全程使用公制单位系统

### 开发约束
- **中文优先**: 面向中国工程师，注释和文档使用中文
- **工程导向**: 优先考虑实际工程应用需求
- **标准遵循**: 遵循中国工程设计规范

## 性能测试和调试

### 内置测试工具
在浏览器开发者控制台中可用：
```javascript
// 综合性能测试
testWaterPropsPerformance()

// 批量计算性能测试
testBatchCalculationPerformance()

// 缓存状态监控
getCacheStats()

// 清空缓存重新测试
clearWaterPropsCache()
```

### 性能监控
- 实时监控计算调用次数和耗时
- 缓存命中率统计
- 内存使用情况跟踪

### 调试建议
- 开启浏览器开发者工具查看性能分析
- 使用性能测试函数验证优化效果
- 监控缓存状态确保内存效率