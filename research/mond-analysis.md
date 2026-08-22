# Mond v2.2 Analysis

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** HIGH (90%)

---

## Overview

Mond is an iOS 27 utility app that provides MobileGestalt editing, PosterBoard customization, and HouseArrest file browsing. It uses the BadQuery exploit to gain sandbox access.

**Version:** 2.2  
**Created:** July 2026  
**Author:** roooot (with contributions from forcequit, jailbreak.party)  
**License:** AGPL-3.0 (for exploit code)

---

## Architecture

```
mond
├── App Entry (mond.swift)
├── Exploits
│   ├── bad_query/ (C implementation)
│   ├── cmg.swift (ContainerManager exploit)
│   └── unsbx.swift (Sandbox escape wrapper)
├── Helpers
│   ├── utils.swift (Utilities, paths, respring)
│   ├── mg.swift (MobileGestalt manipulation)
│   ├── sbx.swift (Sandbox extension helpers)
│   ├── keepalive.swift (Background keep-alive)
│   └── posterboard/
│       ├── poster.swift
│       └── tendies.swift
└── Views
    ├── app/
    │   ├── ContentView.swift
    │   ├── SettingsView.swift
    │   └── LogView.swift
    └── tweaks/
        ├── SantanderView.swift
        ├── mobilegestalt/
        │   ├── GestaltView.swift
        │   └── CEView.swift
        └── posterboard/
            ├── PosterView.swift
            └── TendiesView.swift
```

---

## Key Components

### 1. App Entry (mond.swift)

**Purpose:** Main app initialization and lifecycle

**Key Features:**
- Debug detection (`is_debugged()`)
- Keep-alive initialization
- Method selection (bad_query vs cmg)
- UIDocumentPickerViewController swizzling

**Evidence:** mond.swift:28-82

### 2. Exploit System

#### BadQuery (Primary)
- **Language:** C
- **File:** bad_query.c, bad_query.h
- **Purpose:** Sandbox escape via ContainerManager

#### CMG (Fallback)
- **Language:** Swift
- **File:** cmg.swift
- **Purpose:** Alternative ContainerManager exploit

#### UNSBX (Wrapper)
- **Language:** Swift
- **File:** unsbx.swift
- **Purpose:** Unified exploit interface

**Evidence:** unsbx.swift:13-146

### 3. MobileGestalt Helper (mg.swift)

**Purpose:** Read, modify, and write MobileGestalt.plist

**Key Functions:**
- `mg_load()` - Load current MobileGestalt
- `mg_apply()` - Apply selected tweaks
- `mg_revert()` - Revert to backup
- `mg_write()` - Write MobileGestalt file
- `cache_data_offset()` - Find binary offset for key

**Tweaks Available:**
- Dynamic Island enable
- Always-On Display
- Boot/Shutdown chime
- Charge Limit
- Tap to Wake
- Camera Control
- Apple Pencil
- Action Button
- Collision SOS
- Stage Manager
- iPad apps on iPhone
- iPadOS mode
- Internal features
- Region restrictions
- Apple Intelligence spoof

**Evidence:** mg.swift:143-292

### 4. Utilities (utils.swift)

**Key Functions:**
- `is_debugged()` - Check if debugger attached
- `is_supported()` - Check iOS version (27.0.0)
- `has_home_button()` - Detect device type
- `machine_name()` - Get device identifier
- Respring via WebView

**Key Paths:**
```swift
enum TweakPaths {
    static var gestalt = "/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist"
    static var gestalt_dir = "/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/"
    static var apps = "/private/var/mobile/Containers/Data/Application/"
}
```

**Evidence:** utils.swift:68-72

### 5. Keep Alive (keepalive.swift)

**Purpose:** Keep app running in background

**Mechanism:**
- Plays silent audio in loop
- Uses AVAudioSession with `.mixWithOthers`
- Timer-based playback restart

**Evidence:** keepalive.swift:14-50

---

## MobileGestalt Tweaks

### Dynamic Island

```swift
mg_tweak(
    title: "Enable Dynamic Island Capability",
    minv: 19.0,
    key: "YlEtTtHlNesRBMal1CqRaA",
    value: 1,
    info_t: .info,
    info_msg: "An alternate way to enable the Dynamic Island, as used by Nugget."
)
```

**Evidence:** mg.swift:144

### ArtworkDeviceSubType Values

```swift
var selected_st_value: Int {
    switch selected_st {
    case "og": return og_st
    case "no_dynamic_island": return 0
    case "14p": return 2436
    case "14pm": return 2796
    case "15pm": return 2976
    case "16p": return 2622
    case "16pm": return 2868
    case "air": return 2736
    case "x": return 2436
    default: return 0
    }
}
```

**Evidence:** mg.swift:395-418

---

## File Write System

### Atomic Write
Uses temp file + replaceItemAt for safe writes.

### In-Place Write (for persistence)
Writes directly to same inode to prevent iOS from regenerating cache on reboot.

**Evidence:** mg.swift:618-684

---

## Device Support Check

```swift
func is_device_good() -> Bool {
    let supported: [String] = [
        "iPhone15,2", "iPhone15,3", "iPhone15,4", "iPhone15,5",
        "iPhone16,1", "iPhone16,2", "iPhone17,3", "iPhone17,4",
        "iPhone17,1", "iPhone17,2", "iPhone18,3", "iPhone18,1",
        "iPhone18,2", "iPhone17,5"
    ]
    
    if supported.contains(machine_name()) && doubleSystemVersion() < 19.0 {
        return true
    }
    
    return false
}
```

**Note:** This list excludes A13 devices (iPhone 11 series) but they ARE supported by iOS 27.

---

## Respring Mechanism

Uses WebView-based respring exploit:
1. Creates WKWebView
2. Loads HTML with iframe
3. iframe uses `backdrop-filter: blur()` with extreme values
4. Triggers memory pressure leading to SpringBoard crash
5. SpringBoard auto-restarts

**Evidence:** utils.swift:78-126

---

## Settings

| Setting | Default | Purpose |
|---------|---------|---------|
| method | "bad_query" | Exploit method selection |
| ka_on | true | Keep alive enabled |
| atomic_write | true | Use atomic file writes |
| ignore_failure | false | Allow tweaks even if exploit fails |

---

## Summary

| Component | Status | Confidence |
|-----------|--------|------------|
| Architecture understood | VERIFIED | 95% |
| Exploit system documented | VERIFIED | 90% |
| MobileGestalt tweaks cataloged | VERIFIED | 95% |
| File write system analyzed | HIGH | 85% |
| Respring mechanism understood | HIGH | 85% |

**Status:** COMPLETE  
**Next:** Create gestaltedit-analysis.md
