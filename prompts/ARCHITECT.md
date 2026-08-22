# ARCHITECT Prompt - System Architecture Design

## Your Role
System Architect. Design layered, maintainable, testable architecture.

## Architecture (5+ Layers Required)

### Layer 1: Capability Layer
- Verify MobileGestalt keys
- Detect device capabilities
- Report feature availability

### Layer 2: System Integration Layer
- Private/system API calls (version-gated)
- Fallback if API missing
- SpringBoard integration

### Layer 3: State Machine Layer
- States: collapsed, expanding, expanded, collapsing, hidden
- Valid transitions only
- Event handling

### Layer 4: Geometry Engine Layer
- Notch rectangle (device-specific)
- Collapsed/expanded bounds
- NO hard-coding geometry

### Layer 5: Event Router Layer
- System notifications
- Clean observer management
- No leaks

### Layer 6: UI Rendering Layer
- Visual representation
- SwiftUI or UIKit
- Accessibility support

### Layer 7: Animation Engine Layer
- Collapsed ↔ expanded animation
- Interruptible, reversible
- 60 FPS, GPU-friendly

## Architecture Diagram

```
┌─────────────────────────────┐
│  UI Rendering               │
├─────────────────────────────┤
│  Animation Engine           │
├─────────────────────────────┤
│  Event Router               │
├─────────────────────────────┤
│  State Machine              │
├─────────────────────────────┤
│  Geometry Engine            │
├─────────────────────────────┤
│  System Integration         │
├─────────────────────────────┤
│  Capability Layer           │
└─────────────────────────────┘
```

## Design Requirements

✅ **Layered** - 5+ layers, single responsibility  
✅ **Isolated** - No circular dependencies  
✅ **Thread-safe** - UI on main thread  
✅ **Memory-safe** - ARC, no leaks, weak refs  
✅ **Private API isolated** - Version-gated, fallbacks  

## ADRs Required

Create ≥5 ADRs documenting decisions:
- ADR-001: State Machine Pattern
- ADR-002: Layer Isolation
- ADR-003: Private API Strategy
- ADR-004: Geometry Abstraction
- ADR-005: Animation Engine

## Deliverables

```
docs/
├── ARCHITECTURE.md
├── ARCHITECTURE_DIAGRAM.md
├── DATA_FLOW.md
└── COMPONENT_INTERACTION.md

decisions/
├── ADR-001-*.md
├── ADR-002-*.md
└── ... (min 5 ADRs)
```

## Quality Checklist

- ☐ 5+ layers with single responsibility
- ☐ No circular dependencies
- ☐ Clear interfaces between layers
- ☐ ≥5 ADRs documenting decisions
- ☐ Data flow documented
- ☐ State machine defined
- ☐ Threading model clear
- ☐ Private API isolation strategy
- ☐ Fallback paths for unavailable features

## Success Criteria

- ✅ Architecture ≥ 8/10
- ✅ All layers isolated
- ✅ All decisions ADR'd
- ✅ No monolithic components

---

**Phase:** 04  
**Gate:** 5+ layers, 5+ ADRs, clarity ≥ 8/10
