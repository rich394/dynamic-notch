# MobileGestalt Map

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** HIGH (90%)

---

## MobileGestalt Overview

MobileGestalt is a private framework used by iOS to store and query device capabilities, hardware information, and feature flags. The central file is:

```
/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist
```

---

## File Structure

```
com.apple.MobileGestalt.plist
├── CacheData (Data) - Binary gestalt data
├── CacheExtra (Dictionary) - Human-readable capabilities
│   ├── ArtworkDeviceSubType (Int) - Dynamic Island subtype
│   ├── ArtworkDeviceProductDescription (String) - Device name
│   ├── h9jDsbgj7xIVeIQ8S3/X3Q (String) - Product type
│   └── ... (hundreds of other keys)
└── ... (other top-level keys)
```

---

## Dynamic Island Subtypes (VERIFIED)

| Subtype | Device | Source |
|---------|--------|--------|
| 2556 | iPhone 14 Pro | GestaltEdit, Nugget |
| 2796 | iPhone 14 Pro Max | GestaltEdit, Nugget |
| 2976 | iPhone 15 Pro Max | GestaltEdit, Nugget |
| 2622 | iPhone 16 Pro | GestaltEdit, Nugget |
| 2868 | iPhone 16 Pro Max | GestaltEdit, Nugget |
| 2736 | iPhone Air | GestaltEdit, Nugget |

**Evidence:** mond source code (mg.swift:395-418)

---

## Key MobileGestalt Keys

### Dynamic Island Related

| Key | Type | Purpose | Evidence |
|-----|------|---------|----------|
| `YlEtTtHlNesRBMal1CqRaA` | Int | Enable Dynamic Island capability | mg.swift:144 |
| `oPeik/9e8lQWMszEjbPzng` | Dict | Artwork device info | mg.swift:467 |
| `oPeik/9e8lQWMszEjbPzng.ArtworkDeviceSubType` | Int | Dynamic Island subtype | mg.swift:469 |
| `oPeik/9e8lQWMszEjbPzng.ArtworkDeviceProductDescription` | String | Device marketing name | mg.swift:470 |

### Device Information

| Key | Type | Purpose | Evidence |
|-----|------|---------|----------|
| `h9jDsbgj7xIVeIQ8S3/X3Q` | String | Product type (e.g., iPhone14,2) | mg.swift:480 |
| `mtrAoWJ3gsq+I90ZnQ0vQw` | Int | Device class/type | mg.swift:231 |

### Feature Flags

| Key | Type | Purpose | Min Version |
|-----|------|---------|-------------|
| `2OOJf1VhaM7NxfRok3HbWQ` | Int | Always-On Display | 18.0 |
| `j8/Omm6s1lsmTDFsXjsBfA` | Int | Always-On Display alt | 18.0 |
| `ykpu7qyhqFweVMKtxNylWA` | Int | AOD Vibrancy | 18.0 |
| `UIParallaxCapability` | Int | Wallpaper Parallax | - |
| `SAGvsp6O6kAQ4fEfDJpC4Q` | Int | Liquid Glass Low-Perf Mode | 19.0 |
| `QHxt+hGLaBPbQJbXiUJX3w` | Int | Boot/Shutdown Chime | - |
| `37NVydb//GP/GrhuTN+exg` | Int | Charge Limit Menu | 17.0 |
| `yZf3GTRMGTuwSV/lD7Cagw` | Int | Tap to Wake | - |
| `CwvKxM2cEogD3p+HYgaW0Q` | Int | iPhone 16 Camera Control | 18.0 |
| `oOV1jhJbdV3AddkcCg0AEA` | Int | iPhone 16 Camera Control alt | 18.0 |
| `yhHcB0iH0d1XzPO/CFd3ow` | Int | Apple Pencil Settings | - |
| `cT44WE1EohiwRzhsZ8xEsw` | Int | Action Button Settings | 17.0 |
| `HCzWusHQwZDea6nNhaKndw` | Int | Collision SOS | - |
| `6IejgN+1Fmu5/QrZFOIeNw` | Int | Pulse Width Modulation | 19.0 |
| `XYlJKKkj2hztRP1NWWnhlw` | Int | Security Research Device | 26.0 |
| `9MZ5AdH43csAUajl/dU+IQ` | Int | Allow iPad Apps | - |
| `qeaj75wk3HF4DwQ8qbIi7g` | Int | Stage Manager Support | - |
| `EqrsVvjcYDdxHBiQmGhAWw` | Int | Apple Internal Install | - |
| `LBJfwOEzExRxzlAnSuI7eg` | Int | Internal Storage View | - |

### Region/Spoofing Keys

| Key | Type | Purpose |
|-----|------|---------|
| `h63QSdBCiT/z0WU6rdQv6Q` | String | Region code |
| `zHeENZu+wbg7PUprNwBWg` | String | Region code alt |
| `A62OafQ85EJAiiqKn4agtg` | Int | Apple Intelligence enable |
| `Oji6HRoPi7rH7HPdWVakuw` | Int | Internal settings bundle |

### iPadOS Mode Keys

| Key | Type | Purpose |
|-----|------|---------|
| `mG0AnH/Vy1veoqoLRAIgTA` | Int | iPadOS mode flag |
| `UCG5MkVahJxG1YULbbd5Bg` | Int | iPadOS mode flag |
| `ZYqko/XM5zD3XBfN5RmaXA` | Int | iPadOS mode flag |
| `nVh/gwNpy7Jv1NOk00CMrw` | Int | iPadOS mode flag |
| `uKc7FPnEO++lVhHWHFlGbQ` | Int | iPadOS mode flag |

---

## MobileGestalt Access Methods

### Method 1: BadQuery (Primary)
- **Library:** libsystem_containermanager.dylib
- **Class:** 13 (MCMSharedSystemDataContainer)
- **Identifier:** systemgroup.com.apple.mobilegestaltcache
- **Part:** 3 (Library/Caches)
- **Flags:** 0x0000008000000000ULL
- **Path Traversal:** `../../../../../../../..` + target path

### Method 2: CMG (Fallback)
- **Library:** libsystem_containermanager.dylib
- **Functions:** container_query_create, container_query_set_class, etc.
- **Same approach as BadQuery but different entry point**

---

## Device Identification

### Machine Names (A13 devices)

| Model | Identifier | Chip |
|-------|------------|------|
| iPhone 11 | iPhone12,1 | A13 |
| iPhone 11 Pro | iPhone12,3 | A13 |
| iPhone 11 Pro Max | iPhone12,5 | A13 |

### Supported Device List (from mond)

```swift
let supported: [String] = [
    "iPhone15,2", "iPhone15,3", "iPhone15,4", "iPhone15,5",
    "iPhone16,1", "iPhone16,2", "iPhone17,3", "iPhone17,4",
    "iPhone17,1", "iPhone17,2", "iPhone18,3", "iPhone18,1",
    "iPhone18,2", "iPhone17,5"
]
```

**Note:** This list includes A14+ devices. A13 devices (iPhone 11 series) are NOT in this list but are supported by iOS 27.

---

## CacheData Binary Format

CacheData contains binary-encoded device information. The offset for specific keys can be found by:

1. Scanning `__TEXT.__cstring` for the key string
2. Scanning `__AUTH_CONST.__const` or `__DATA_CONST.__const` for pointers to the key
3. Reading the offset from a known position in the const section

**Evidence:** mg.swift:326-378

---

## Summary

| Item | Status | Confidence |
|------|--------|------------|
| File location verified | VERIFIED | 100% |
| Dynamic Island subtypes mapped | VERIFIED | 100% |
| Key structure understood | HIGH | 85% |
| Access methods documented | VERIFIED | 95% |
| Binary format partially understood | MEDIUM | 60% |

**Status:** COMPLETE  
**Next:** Create badquery-mcm-analysis.md
