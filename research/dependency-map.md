# Dependency Map

**Scan Date:** 2026-08-22  
**Confidence:** HIGH (90%)

---

## Dependency Graph

```
┌─────────────────────────────────────────────────────────────────┐
│                    DYNAMIC NOTCH PROJECT                        │
│                      (Phase 00-10)                              │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    PHASE 00-03: RESEARCH                        │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │  GestaltEdit │  │    mond     │  │   iOS 27    │            │
│  │   (IPA)      │  │   (IPA)     │  │  Analysis   │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    PHASE 04: ARCHITECTURE                       │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  Layer 1: Capability Layer (Feature Detection)          │   │
│  │  Layer 2: System Integration (Private APIs)             │   │
│  │  Layer 3: State Machine (State Management)              │   │
│  │  Layer 4: Geometry Engine (Layout Calculation)          │   │
│  │  Layer 5: Event Router (System Events)                  │   │
│  │  Layer 6: UI Renderer (Visual Representation)           │   │
│  │  Layer 7: Animation Engine (Transitions)                │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    PHASE 05-06: IMPLEMENTATION                  │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │  Prototype   │  │  Full Source │  │   Tests     │            │
│  │  (UI + Core) │  │   (src/)    │  │  (test/)    │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    PHASE 07-10: QUALITY                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ Performance │  │   Security   │  │   Release   │            │
│  │   (opt.)    │  │  (review)    │  │   (build)   │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
└─────────────────────────────────────────────────────────────────┘
```

---

## Reference App Dependencies

### GestaltEdit (v1.2.1)

```
GestaltEdit.app
├── GestaltEdit (binary)
│   ├── GestaltAccess.h/.m
│   │   ├── MobileGestalt private framework
│   │   └── SystemConfiguration framework
│   ├── BadQueryBridge.m
│   │   ├── bad_query exploit
│   │   └── Sandbox escape
│   ├── GestaltBackupStore.swift
│   │   └── UserDefaults
│   └── ContentView.swift
│       └── SwiftUI
├── Assets.car
├── Info.plist
└── Localizable.strings (zh-Hans)
```

**Dependencies:**
- iOS 14+ (minimum deployment)
- MobileGestalt private framework
- SystemConfiguration framework
- SwiftUI framework

### mond (v2.2)

```
mond.app
├── mond (binary)
│   ├── mond.swift (entry)
│   ├── bridging.h
│   ├── exploit/
│   │   ├── unsbx.swift (sandbox escape)
│   │   ├── cmg.swift (MobileGestalt exploit)
│   │   └── bad_query/
│   │       ├── bad_query.h
│   │       └── bad_query.c
│   ├── helpers/
│   │   ├── utils.swift
│   │   ├── sbx.swift
│   │   ├── mg.swift
│   │   ├── keepalive.swift
│   │   └── posterboard/
│   │       ├── tendies.swift
│   │       └── poster.swift
│   └── views/
│       ├── app/
│       │   ├── ContentView.swift
│       │   ├── SettingsView.swift
│       │   └── LogView.swift
│       └── tweaks/
│           ├── SantanderView.swift
│           ├── mobilegestalt/
│           │   ├── GestaltView.swift
│           │   └── CEView.swift
│           └── posterboard/
│               ├── PosterView.swift
│               └── TendiesView.swift
├── Assets.car
├── ZIPFoundation_ZIPFoundation.bundle
└── Info.plist
```

**Dependencies:**
- iOS 15+ (minimum deployment)
- MobileGestalt private framework
- Sandbox escape (bad_query exploit)
- SwiftUI framework
- ZIPFoundation (SPM)

---

## Private API Dependencies

| API | Framework | Used By | Purpose |
|-----|-----------|---------|---------|
| MobileGestalt | MobileGestalt.framework | GestaltEdit, mond | Device info, gestalt queries |
| BadQuery | Custom exploit | GestaltEdit, mond | Sandbox escape |
| unsbx | Custom exploit | mond | Sandbox escape |
| CMG | Custom exploit | mond | MobileGestalt exploit |

---

## Framework Dependencies

| Framework | Type | Used By | Purpose |
|-----------|------|---------|---------|
| SwiftUI | System | Both | UI framework |
| UIKit | System | Both | App lifecycle |
| Foundation | System | Both | Core utilities |
| SystemConfiguration | System | GestaltEdit | Network info |
| ZIPFoundation | SPM | mond | ZIP handling |

---

## Build Dependencies

### GestaltEdit
```
Xcode 14+ → Swift 5.7+ → iOS 14+ deployment → ARM64
```

### mond
```
Xcode 14+ → Swift 5.7+ → iOS 15+ deployment → ARM64
```

---

## Dynamic Notch Dependencies (Future)

```
Dynamic Notch
├── iOS 27 (required)
├── A12/A13 chip (required)
├── Private APIs (research needed)
│   ├── MobileGestalt (for device info)
│   ├── SystemConfiguration (for events)
│   └── CoreAnimation (for notch rendering)
├── Public APIs
│   ├── SwiftUI (UI)
│   ├── UIKit (lifecycle)
│   └── CoreGraphics (geometry)
└── Device Support
    ├── iPhone XS (A12)
    ├── iPhone XS Max (A12)
    ├── iPhone XR (A12)
    ├── iPhone 11 (A13)
    ├── iPhone 11 Pro (A13)
    └── iPhone 11 Pro Max (A13)
```

---

**Status:** COMPLETE  
**Next:** Create unknowns.md
