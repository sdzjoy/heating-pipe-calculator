# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a professional hot water heating pipe diameter calculation tool designed for HVAC engineers. The application is a self-contained HTML file that includes all CSS, JavaScript, and data inline - making it completely portable and offline-capable.

## Architecture

### Single-File Design
The entire application is contained in a single HTML file (`heating-pipe-calculator-vX.X.X.html`) with:
- **Frontend**: Pure HTML5 + CSS3 + JavaScript (no frameworks)
- **Math Rendering**: MathJax library for displaying formulas
- **Icons**: Local Unicode-based icon system (migrated from RemixIcon CDN)
- **Data**: Inline water properties and pipe specification databases

### Core Calculation Modes
The application has four main calculation modes:

1. **Single Pipe Mode** (`single-mode-container`): Individual pipe diameter calculations
2. **Batch Mode** (`batch-mode-container`): Multiple independent pipe calculations
3. **Pipeline Mode** (`pipeline-mode-container`): Heat load accumulation calculations for heating networks
4. **Loop Mode** (`loop-mode-container`): Radiator loop system calculations

### Key Components

#### DOM Structure
- **Mode Switching**: `switchMode()` function handles mode transitions
- **DOM References**: All elements referenced through `dom` object (around line 3700)
- **Event Listeners**: Centralized in main script section (around line 4100)

#### Calculation Engine
- **Core Function**: `calculateForOneLoad()` - main calculation logic
- **Water Properties**: `getWaterProperties()` - temperature-dependent properties
- **Pipe Materials**: `pipeMaterials` object - contains all pipe specifications
- **Flow Conversion**: `convertToDisplayUnit()` - handles unit conversions

#### Data Management
- **Water Properties Database**: Inline arrays for density, viscosity, specific heat
- **Pipe Specifications**: Material-specific roughness values and standard sizes
- **Design Parameters**: Temperature ranges, velocity limits, pressure loss constraints

## Development Commands

### Testing the Application
```bash
# Open the latest version in browser
start heating-pipe-calculator-v0.2.0.html

# For Linux/Mac
open heating-pipe-calculator-v0.2.0.html
```

### Version Management
```bash
# Create new version (update version numbers in file first)
cp heating-pipe-calculator-v0.2.0.html heating-pipe-calculator-v0.2.1.html

# Update version references in the new file:
# - Line 3: Main header comment
# - Line 23: Version comment
# - Line 51: HTML title tag  
# - Line 3180: Main heading
```

### Code Modifications

#### Adding New Pipe Materials
1. Update `pipeMaterials` object (around line 6700)
2. Add material option in HTML (around line 3200)
3. Update material selection logic in `updatePipeDataDisplay()`

#### Adding New Calculation Features
1. Create new mode container in HTML
2. Add DOM references in `dom` object
3. Implement calculation logic following existing patterns
4. Add event listeners and mode switching support

#### Modifying Water Properties
- Update data arrays in `generateWaterPropertiesData()` (around line 6200)
- Ensure interpolation logic in `getWaterProperties()` handles edge cases
- Maintain precision for engineering temperature ranges (0-100°C)

## Important Code Patterns

### Error Handling
- Use `try-catch` blocks around calculations
- Display user-friendly messages via `showToast()`
- Validate inputs before processing

### UI Updates
- Always call `updateMobileXxxInputs()` after table modifications
- Use `debouncedRealTimePreview()` for input change handling
- Update row numbers after table operations

### Result Display
- Group similar pipe diameters using `rowspanCount` logic
- Format numbers consistently (2-3 decimal places)
- Include engineering units in all displays

## File Structure Notes

Since this is a single-file application, code is organized by sections:
- **CSS**: Starts around line 85 (after icon definitions)
- **JavaScript**: Main logic starts around line 3600
- **Data**: Water properties and pipe databases around line 6000
- **Event Handlers**: Around line 4100

## Testing Approach

When making changes:
1. Test all four calculation modes
2. Verify mobile responsiveness
3. Check CSV export functionality
4. Validate calculation accuracy against known engineering values
5. Test theme switching (light/dark modes)

## Critical Flow Calculation Logic (DO NOT MODIFY WITHOUT CAREFUL CONSIDERATION)

### Heat Distribution (热力外线) Calculation Logic
**Location**: `calculatePipelineDistribution()` function around line 5200

**CRITICAL FLOW ACCUMULATION RULE**: 
- Heat loads MUST accumulate from **first node to current node** (forward direction)
- Each pipe segment carries the cumulative load from heat source to that point

```javascript
// CORRECT LOGIC (Fixed in v0.2.0):
for (let j = 0; j <= i; j++) {
    cumulativeLoad += nodeLoads[j].heatLoadRaw;
}

// WRONG LOGIC (was causing errors):
// for (let j = i; j < nodeLoads.length; j++) - This was REVERSED!
```

**Engineering Principle**: In heating distribution networks, pipes closer to the heat source carry more load because they serve all downstream nodes.

### Loop Calculation (环路计算) Flow Distribution Logic  
**Location**: `calculateLoopDistribution()` function around line 5900

**CRITICAL SUPPLY/RETURN PIPE LOGIC**:

#### Supply Pipes (供水管):
- Flow **decreases** from heat source to end (分流给各房间)
- Each segment carries remaining load after upstream room distributions
```javascript
// CORRECT: Supply pipe flow decreases
let supplyLoadsW = [];
let remainingLoad = totalLoadW;
for (const load of physicalLoadsW) {
    supplyLoadsW.push(remainingLoad);
    remainingLoad -= load;
}
```

#### Return Pipes (回水管):
- Flow **increases** from end to heat source (收集各房间回水)  
- Each segment accumulates flow from all upstream rooms
- **CRITICAL**: Must use **original input order**, NOT reversed order!

```javascript
// CORRECT LOGIC (Fixed in v0.2.0):
const originalLoadsW = groups.map(g => (radiatorTypeDetails.get(g.typeName)?.heatOutput || 0) * g.pieces);
let returnLoadsW = [];
let accumulatedLoad = 0;
for (const load of originalLoadsW) {
    accumulatedLoad += load;
    returnLoadsW.push(accumulatedLoad);
}

// WRONG LOGIC (was causing errors):
// Using physicalLoadsW.reverse() - This corrupted the flow direction!
```

**Engineering Principle**: 
- Supply pipes distribute flow to multiple branches (decreasing flow)
- Return pipes collect flow from multiple branches (increasing flow)
- Flow direction must maintain thermal engineering logic

### Validation Test Case
**Test Configuration**: A型×10片(1.80kW), B型×6片(1.32kW), B型×8片(1.76kW)

**Expected Results**:
- **Supply Flow**: 4.88kW → 3.12kW → 1.80kW (decreasing)
- **Return Flow**: 1.80kW → 3.12kW → 4.88kW (increasing)
- **Total Load**: 1.80 + 1.32 + 1.76 = 4.88kW ✓

**IMPORTANT**: Any modifications to these calculation functions MUST maintain the correct flow accumulation logic. Test with the above configuration before deploying changes.

## Common Modification Areas

- **Calculation Logic**: Functions around line 6500
- **UI Components**: Mode containers around line 3300
- **Data Updates**: Material databases around line 6700
- **Export Functions**: CSV generation around line 5800
- **Theme System**: CSS variables around line 160