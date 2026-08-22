# Project Specification - Dynamic Notch

## Overview
Create Dynamic Notch for iPhone A12/A13 running iOS 27. Responsive to system events (music, calls, timer, charging). Smooth animations between collapsed/expanded states.

## Target
- **Devices:** iPhone 11, 11 Pro, 11 Pro Max (and newer A13+ devices)
- **CPU:** A13 Bionic minimum
- **OS:** iOS 27 (Developer Beta 1-4 confirmed)
- **Note:** iPhone XS, XS Max, XR (A12) are NOT supported by iOS 27

## Requirements
- Collapsed state (always visible)
- Expanded state (on interaction)
- System event support (music, calls, timer, charging, etc.)
- Smooth 60 FPS animation
- Device-specific geometry (no hard-coding)
- Memory footprint < 5MB
- Idle CPU < 1%
- Crash-safe with graceful fallbacks

## Architecture Layers (Required)
1. Capability Layer - Feature detection
2. System Integration - Private APIs
3. State Machine - State management
4. Geometry Engine - Layout calculation
5. Event Router - System events
6. UI Renderer - Visual representation
7. Animation Engine - Transitions

## Quality Gates
- Code: ≥ 8/10
- Architecture: ≥ 8/10
- Compatibility: ≥ 8/10
- **Crash Safety: ≥ 9/10** (strict)
- Performance: ≥ 8/10
- Testing: ≥ 8/10
- Documentation: ≥ 8/10

---

**Version:** 1.0  
**Status:** Complete
