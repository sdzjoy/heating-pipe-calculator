# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a professional hot water heating pipe diameter calculation tool designed for HVAC engineers. The application is a self-contained HTML file that includes all CSS, JavaScript, and data inline - making it completely portable and offline-capable.

**Current Version**: v0.2.3 (Latest file: `heating-pipe-calculator-v0.2.3.html`)

## Architecture

### Single-File Design
The entire application is contained in a single HTML file (`heating-pipe-calculator-v0.2.3.html`) with:
- **Frontend**: Pure HTML5 + CSS3 + JavaScript (no frameworks)
- **Math Rendering**: MathJax library for displaying formulas (loaded from CDN)
- **Excel Export**: SheetJS library for .xlsx file generation (loaded from CDN)
- **Icons**: Local Unicode-based icon system (no external dependencies)
- **Data**: Inline water properties and pipe specification databases

### Core Calculation Modes
The application has four main calculation modes:

1. **Single Pipe Mode** (`single-mode-container`): Individual pipe diameter calculations with detailed hydraulic analysis
2. **Batch Mode** (`batch-mode-container`): Multiple independent pipe calculations with tabular results
3. **Heat Distribution Mode** (`pipeline-mode-container`): Heat load accumulation calculations for heating distribution networks (热力外线)
4. **Loop Mode** (`loop-mode-container`): Radiator loop system calculations with supply and return pipe analysis

**Key Enhancement**: Loop Mode now includes **Flow Velocity (流速)** and **Pressure Loss (比摩阻)** columns that display individual values for each pipe segment, addressing previous user feedback about column merging issues.

### Key Components

#### DOM Structure
- **Mode Switching**: `switchMode()` function handles transitions between calculation modes
- **DOM References**: All elements accessed through centralized `dom` object for consistency
- **Event Listeners**: Centralized event binding system with proper cleanup
- **Mobile Responsiveness**: Dynamic input updates via `updateMobileXxxInputs()` functions

#### Calculation Engine
The core calculation system is built around these key functions:

**Primary Functions**:
- **`calculateForOneLoad(heatLoadKW, params)`** - Main calculation engine using Darcy-Weisbach equation
- **`getWaterProperties(temperature)`** - Temperature-dependent water properties with linear interpolation
- **`findOptimalDiameter(calculations, constraints)`** - Optimal pipe diameter selection based on engineering constraints
- **`convertToDisplayUnit(massFlowKgS, supplyTemp, returnTemp)`** - Flow rate unit conversions using heat balance equation

**Calculation Dependencies**:
```
calculateForOneLoad() 
├── getWaterProperties() [Water properties at average temperature]
├── pipeMaterials[materialType] [Material-specific pipe specifications]  
├── Darcy-Weisbach equation [Pressure loss calculation]
├── Colebrook-White equation [Friction factor calculation]
└── Reynolds number analysis [Flow regime determination]
```

**Engineering Principles Applied**:
- **Heat Balance**: Q = ṁ × c × ΔT (Heat load to mass flow conversion)
- **Darcy-Weisbach**: ΔP = f × (L/D) × (ρv²/2) (Pressure loss calculation)
- **Colebrook-White**: 1/√f = -2log₁₀(ε/3.7D + 2.51/Re√f) (Friction factor)
- **Reynolds Number**: Re = ρvD/μ (Flow regime classification)

#### Data Management
- **Water Properties Database**: Temperature-dependent arrays for density (ρ), dynamic viscosity (μ), specific heat capacity (c)
- **Pipe Materials Database**: Material-specific absolute roughness (ε) values and standard pipe sizes
- **Performance Optimization**: Pre-computed water properties cache for common temperatures

#### Specialized Features

**Steel-Combo Material Mode**: 
- **Engineering Logic**: Automatically combines welded steel pipe (DN≤50) with seamless steel pipe (DN>50)
- **Economic Optimization**: Cost-effective welded steel for small diameters, high-pressure seamless steel for larger diameters
- **Implementation**: Dynamic pipe specification merging with deduplication

**Flow Velocity and Pressure Loss Display** (v0.2.3 Enhancement):
- **Supply Pipe Table**: Includes individual velocity and pressure loss values for each segment
- **Return Pipe Table**: Separate velocity and pressure loss calculations following correct flow accumulation logic
- **No Column Merging**: Each pipe segment displays its own hydraulic parameters

## Development Commands

### Testing the Application
```bash
# Windows
start heating-pipe-calculator-v0.2.3.html

# Linux/Mac
open heating-pipe-calculator-v0.2.3.html
```

### Professional Validation Test Cases
The application has been validated with standard HVAC engineering test scenarios:

**Residential Loop System Test**:
- **Configuration**: A型8片(1.44kW) → A型6片(1.08kW) → B型5片(1.00kW) → A型4片(0.72kW)
- **Expected Results**: Supply flow decreases (4.24→3.52→2.52→1.44 kW), return flow increases (0.72→1.72→2.80→4.24 kW)
- **Validation Points**: Flow velocity 0.02-0.12 m/s, pressure loss 0.6-18.1 Pa/m, all within HVAC standards

### Version Management
```bash
# Create new version
cp heating-pipe-calculator-v0.2.3.html heating-pipe-calculator-v0.2.4.html

# Update version references in new file:
# - Line 3: Header comment
# - Line 23: Version number
# - Line 51: HTML title tag
# - Excel export headers throughout the code

# Git workflow
git add .
git commit -m "🆕 v0.2.X: [description of changes]"
git tag -a v0.2.X -m "Version 0.2.X release"
git push origin main --tags
```

## Critical Flow Calculation Logic

### Loop Calculation (环路计算) Flow Distribution
**Location**: `calculateLoopDistribution()` function around line 6000

**CRITICAL SUPPLY/RETURN PIPE LOGIC**:

#### Supply Pipes (供水管):
Flow **decreases** from heat source to end points (flow splitting to radiator groups):
```javascript
// Supply pipe flow calculation - CORRECT LOGIC
let supplyLoadsW = [];
let remainingLoad = totalLoadW;
for (const load of physicalLoadsW) {
    supplyLoadsW.push(remainingLoad);
    remainingLoad -= load; // Flow decreases
}
```

#### Return Pipes (回水管):
Flow **increases** from end points to heat source (flow collection from radiator groups):
```javascript
// Return pipe flow calculation - CORRECT LOGIC
let returnLoadsW = [];
let accumulatedLoad = 0;
for (const load of originalLoadsW) {
    accumulatedLoad += load; // Flow increases
    returnLoadsW.push(accumulatedLoad);
}
```

**Engineering Principle**: 
- Supply pipes distribute flow to multiple branches (decreasing flow pattern)
- Return pipes collect flow from multiple branches (increasing flow pattern)
- Flow direction must follow thermal engineering logic and mass conservation principles

### Heat Distribution (热力外线) Calculation Logic
**Location**: `calculatePipelineDistribution()` function around line 5200

**Flow Accumulation Rule**: Heat loads accumulate from first node to current node (forward flow direction):
```javascript
// CORRECT: Forward accumulation from heat source
for (let j = 0; j <= i; j++) {
    cumulativeLoad += nodeLoads[j].heatLoadRaw;
}
```

## Table Display Logic - Enhanced in v0.2.3

### Loop Results Display Enhancement
**Location**: `displayLoopResults()` function around line 6045

**Flow Velocity and Pressure Loss Columns**:
- **Individual Values**: Each pipe segment displays its own velocity and pressure loss
- **No Merging**: Removed rowspan logic that previously caused column merging issues
- **Accurate Display**: Supply and return pipes show separate hydraulic parameters

**Implementation**:
```javascript
// Supply pipe table - adds velocity and pressure loss columns
const velocityCell = row.insertCell();
velocityCell.textContent = result.supply.velocity ? result.supply.velocity.toFixed(2) : 'N/A';

const pressureCell = row.insertCell();
pressureCell.textContent = result.supply.pressureLoss ? result.supply.pressureLoss.toFixed(1) : 'N/A';
```

### Table Headers
- **Supply Pipe**: 管段名 | 散热器参照 | 热负荷 (kW) | 管径 | 流速 (m/s) | 比摩阻 (Pa/m)
- **Return Pipe**: 管段名 | 散热器参照 | 热负荷 (kW) | 管径 | 流速 (m/s) | 比摩阻 (Pa/m)

## User Interface Improvements

### Dynamic Section Descriptions
Mode-specific descriptions update automatically:
- **Single Mode**: 输入热负荷值，系统将为您推荐最适合的管径规格
- **Loop Mode**: 设置散热器规格和系统布局，计算环路供回水管径

### Terminology Standardization
- Updated from "房间" (room-centric) to "散热器组" (radiator group-centric) language
- More accurately reflects engineering design practices

### Mouse Wheel Protection
Prevents accidental value changes when scrolling over number inputs:
```javascript
// Implementation in initialize() function
function preventWheelOnNumberInputs() {
    document.addEventListener('wheel', function(e) {
        if (e.target.type === 'number' && document.activeElement === e.target) {
            e.preventDefault();
        }
    }, { passive: false });
}
```

## Export Functionality

### Excel Export Enhancement
- **Library**: SheetJS (xlsx) for .xlsx file generation
- **Features**: Automatic column width adjustment, professional formatting
- **Standards Reference**: Correctly references "暖通、热力相关规范" (HVAC engineering standards)
- **Fallback**: Graceful degradation to CSV if SheetJS fails to load

## File Structure

The single HTML file is organized into logical sections:
- **Lines 1-87**: Document header and MathJax configuration
- **Lines 88-1500**: CSS styling system with theme support
- **Lines 1500-3500**: HTML structure for all calculation modes
- **Lines 3500-4000**: DOM element references and initialization
- **Lines 4000-6000**: Event handlers and UI management
- **Lines 6000-7500**: Core calculation functions
- **Lines 7500-8000**: Water properties and material databases
- **Lines 8000+**: Application initialization and startup

## Testing Approach

When making changes:
1. **All Modes**: Test single, batch, heat distribution, and loop calculation modes
2. **Flow Logic**: Verify supply flow decreases and return flow increases in loop mode
3. **Table Display**: Ensure velocity and pressure loss columns show individual values (no merging)
4. **Mobile**: Test responsive behavior on different screen sizes
5. **Export**: Verify Excel export functionality with sample data
6. **Engineering Values**: Validate results against known HVAC engineering standards

## Common Modification Areas

- **Calculation Logic**: Core functions around lines 6000-7500
- **UI Components**: Mode containers and forms around lines 1500-3500  
- **Table Display**: Result display functions around lines 6000-6500
- **Material Database**: Pipe specifications around lines 7500-8000
- **Export Functions**: Excel generation around lines 5500-6000
- **Theme System**: CSS variables and styling around lines 100-1500

## Important Notes

### Code Stability
The flow calculation logic has been thoroughly tested and validated. Any modifications to `calculateLoopDistribution()` or `displayLoopResults()` functions must maintain the correct flow accumulation patterns and hydraulic engineering principles.

### Performance Considerations
- Water properties are pre-computed and cached for common temperatures
- Pipe specifications are sorted for optimal diameter selection
- DOM updates are batched to minimize reflow/repaint cycles

### Browser Compatibility
- Modern browsers with ES6+ support required
- MathJax and SheetJS loaded from CDN (requires internet connection for first load)
- Fallback handling for CDN failures implemented