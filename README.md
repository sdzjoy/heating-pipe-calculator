# Hot Water Heating Pipe Calculator v0.2.3
## 热水供暖管径计算器

<div align="center">

![GitHub stars](https://img.shields.io/github/stars/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub forks](https://img.shields.io/github/forks/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub issues](https://img.shields.io/github/issues/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub license](https://img.shields.io/github/license/sdzjoy/heating-pipe-calculator?style=for-the-badge)
![GitHub last commit](https://img.shields.io/github/last-commit/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)
![GitHub repo size](https://img.shields.io/github/repo-size/sdzjoy/heating-pipe-calculator?style=for-the-badge&logo=github)

</div>

## About | 项目简介

A professional hot water heating pipe diameter calculation tool designed for HVAC engineers. Based on standard fluid dynamics formulas and engineering thermodynamics principles, it accurately calculates the optimal diameter of pipes in hot water heating systems to ensure efficient and economical system operation.

这是一个专为暖通空调工程师设计的热水供暖管道直径计算工具。软件基于标准的流体力学公式和工程热力学原理，能够准确计算出热水供暖系统中管道的最优直径，确保系统运行高效、经济。

## Quick Start | 快速开始

### 📥 Download | 下载

**Latest Version v0.2.3 | 最新版本 v0.2.3:**

- **[⬇️ Download v0.2.3](https://github.com/sdzjoy/heating-pipe-calculator/releases/latest/download/heating-pipe-calculator-v0.2.3.html)**
- **[🔗 View All Releases | 查看所有版本](https://github.com/sdzjoy/heating-pipe-calculator/releases)**
- **[📋 Raw File | 源文件](https://raw.githubusercontent.com/sdzjoy/heating-pipe-calculator/main/heating-pipe-calculator-v0.2.3.html)**

### 🚀 Getting Started | 开始使用

1. **Download | 下载**: Click the download link above | 点击上方下载链接
2. **Open | 打开**: Open the HTML file in any modern browser | 在任意现代浏览器中打开HTML文件  
3. **Use | 使用**: No installation required, works offline | 无需安装，支持离线使用

## Features | 主要功能

- **Single Pipe Calculation | 单根管道计算**: Calculate diameter and hydraulic parameters for individual pipe sections
- **Batch Calculation | 批量计算**: Calculate multiple pipe sections simultaneously, supports Excel data import
- **Loop Calculation | 环路计算**: Calculate supply and return pipes for radiator loop systems

## Technical Features | 技术特点

- **🎯 High Precision Data | 高精度数据**: Optimized engineering water property database with <1% error | 优化的工程水物性数据库，误差<1%
- **⚡ Advanced Calculations | 高级计算**: 
  - Pressure loss calculation based on Darcy-Weisbach equation | 基于达西-韦斯巴赫方程计算压力损失
  - Friction coefficient calculation using Colebrook-White equation | 使用科尔布鲁克-怀特方程计算摩擦系数
- **📊 Comprehensive Database | 全面数据库**: Built-in complete water property database (density, specific heat, viscosity, etc.) | 内置完整的水物性数据库（密度、比热、粘度等）
- **🔧 Multi-Material Support | 多管材支持**: Steel, plastic, composite pipes with accurate roughness values | 钢管、塑料管、复合管等，精确糙率值
- **📏 Standard Compliant | 标准兼容**: Complies with Chinese engineering design standards | 符合中国工程设计规范要求
- **🎨 Modern UI | 现代界面**: Light/dark theme toggle support | 支持明暗主题切换
- **📱 Cross-Platform | 跨平台**: Responsive design with mobile support | 响应式设计，支持移动端使用

## Usage | 使用方法

1. Open `heating-pipe-calculator-v0.2.3.html` directly in your browser | 直接在浏览器中打开 `heating-pipe-calculator-v0.2.3.html` 文件
2. Select calculation mode (single pipe/batch/loop calculation) | 选择计算模式（单管/批量/环路计算）
3. Input relevant parameters (temperature, flow rate, pipe material, etc.) | 输入相关参数（温度、流量、管材等）
4. Click calculate button to get results | 点击计算按钮获取结果
5. Export calculation results to Excel file | 可导出计算结果为Excel文件

## Tech Stack | 技术架构

- **Frontend | 前端**: Pure HTML5 + CSS3 + JavaScript
- **Math Rendering | 数学渲染**: MathJax Library
- **Icons | 图标**: RemixIcon Library
- **Data | 数据**: Built-in water properties and pipe specification database

## Version History | 版本历史

### v0.2.3 (Latest | 最新版本)
- **🎯 UI Enhancement | 界面体验提升**:
  - Dynamic section descriptions: Parameter input area now displays mode-specific guidance | 动态章节描述：参数输入区域现在根据不同计算模式显示相应说明
  - Fixed confusing "开始计算" (Start Calculation) title that looked like a button, changed to "参数输入" (Parameter Input) | 修正容易混淆为按钮的"开始计算"标题，改为"参数输入"
- **📝 Terminology Standardization | 术语标准化**:
  - Loop calculation mode updated from "房间" (room-centric) to "散热器组" (radiator group-centric) language | 环路计算模式从"房间"改为"散热器组"术语，更准确反映功能特性
  - Step 2 title: "布置各房间散热器" → "配置散热器组" | 步骤二标题：从"布置各房间散热器"改为"配置散热器组"
  - Button text: "添加房间" → "添加散热器组" | 按钮文字：从"添加房间"改为"添加散热器组"
  - Table header: "房间序号" → "序号" | 表格标题：从"房间序号"改为"序号"
- **📚 Documentation | 文档完善**:
  - Enhanced CLAUDE.md with latest feature documentation and implementation details | 完善CLAUDE.md文档，添加最新功能说明和实现细节
  - Added dynamic description switching implementation (`updateSectionDescription()` function) | 添加动态描述切换实现（`updateSectionDescription()`函数）
- **🗂️ Project Maintenance | 项目维护**:
  - Cleaned up legacy version files to maintain project structure | 清理旧版本文件，保持项目结构整洁

### v0.2.1
- **🐛 Critical Bug Fix | 关键错误修复**:
  - Fixed major flow distribution logic error in loop calculation module | 修复环路计算模块中的重大流量分配逻辑错误
  - Fixed return pipe flow accumulation using wrong direction (reversed order) | 修复回水管流量累加使用错误方向（反向顺序）的问题
  - Corrected heat distribution calculation flow accumulation logic | 修正热力外线计算的流量累加逻辑
- **🔧 Engineering Accuracy | 工程精度提升**:
  - Supply pipes now correctly show decreasing flow from heat source to end | 供水管现在正确显示从热源到末端的递减流量
  - Return pipes now correctly show increasing flow from end to heat source | 回水管现在正确显示从末端到热源的递增流量
  - Flow distribution now follows proper thermal engineering principles | 流量分配现在遵循正确的热工学原理
- **📚 Documentation | 文档改进**:
  - Added critical flow calculation logic documentation in CLAUDE.md | 在CLAUDE.md中添加关键流量计算逻辑文档
  - Documented validation test cases to prevent future regressions | 记录验证测试用例以防止未来回归错误

### v0.1.8
- **🆕 New Feature | 新功能**:
  - Added one-click clear function for radiator groups in loop calculation mode | 为环路计算散热器组添加一键清空功能
  - Enhanced user operation efficiency for bulk data management | 提升大批量数据的操作效率
- **🛡️ Safety Enhancement | 安全增强**:
  - Added confirmation dialog to prevent accidental data clearing | 添加确认对话框防止误操作
  - Smart validation for empty data scenarios | 智能检测空数据场景
- **🎨 UI Improvement | 界面改进**:
  - Optimized button layout with flex design | 优化按钮布局使用弹性设计
  - Added distinctive red gradient styling for clear operation | 为清空操作添加醒目的红色渐变样式
  - Full support for light/dark theme modes | 完全支持明暗主题模式

### v0.1.7
- **🏷️ Name Update | 名称更新**:
  - Updated software name from "供暖管径计算器" to "热水供暖管径计算器" | 将软件名称从"供暖管径计算器"更新为"热水供暖管径计算器"
  - English name updated to "Hot Water Heating Pipe Calculator" | 英文名称更新为"Hot Water Heating Pipe Calculator"
  - Clarified that the tool is specifically for hot water heating systems | 明确说明该工具专用于热水供暖系统

### v0.1.6
- **🐛 Bug Fix | Bug修复**:
  - Fixed CSV export issue where pipe segment numbers were incorrectly recognized as dates by Excel | 修复CSV导出中管段序号被Excel误认为日期的问题
  - Added tab prefix to pipe segment numbers in CSV exports to force text format | 在CSV导出中为管段序号添加制表符前缀强制文本格式

### v0.1.5
- **🚀 UI Enhancement | 界面优化**:
  - Auto-populate radiator group with first defined type instead of fixed "A" | 散热器组自动使用第一个已定义类型而非固定"A"
  - Auto-create radiator types when manually entered in groups | 在散热器组中手动输入类型时自动创建散热器类型
  - Enhanced user prompts for completing heat output specifications | 完善散热量规格完成提示

### v0.1.4
- **🚀 UI Enhancement | 界面优化**:
  - Loop mode radiator groups now default to "A" type instead of blank | 环路模式散热器组默认为"A"型而非空白
  - Improved user experience for manual radiator group addition | 优化手动添加散热器组的用户体验

### v0.1.3
- **🔧 Data Precision Fix | 数据精度修复**: 
  - Restored original high-precision water property database | 恢复原始高精度水物性参数数据库
  - Fixed viscosity calculation errors (reduced from 98.3% to <1% error) | 修复粘度计算误差（从98.3%降至<1%误差）
  - Improved accuracy for engineering calculations | 提升工程计算精度
- **📊 Data Quality Enhancement | 数据质量提升**:
  - Verified precision against standard engineering values | 对标准工程值进行精度验证
  - Maintained optimal accuracy in common temperature range (0-100°C) | 在常用温度范围(0-100°C)保持最佳精度

### v0.1.2
- **❌ Known Issues | 已知问题**: IAPWS data precision issues (fixed in v0.1.3) | IAPWS数据精度问题（v0.1.3已修复）

### v0.1.1
- **🎉 Initial Release | 初始版本**: Complete hot water heating pipe calculator with all core features | 包含所有核心功能的完整热水供暖管径计算器

## Browser Compatibility | 浏览器兼容性

Supports modern browsers | 支持现代浏览器：
- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## License | 开源协议

MIT License

## 📈 Star History | Stars 历史

<div align="center">

[![Star History Chart](https://api.star-history.com/svg?repos=sdzjoy/heating-pipe-calculator&type=Date)](https://star-history.com/#sdzjoy/heating-pipe-calculator&Date)

</div>

## Contributing | 贡献

Welcome to submit Issues and Pull Requests to improve this project.

欢迎提交Issue和Pull Request来改进这个项目。