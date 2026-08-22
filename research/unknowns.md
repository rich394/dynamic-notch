# Unknowns Tracker

**Phase:** 06  
**Date:** 2026-08-22  
**Status:** 20/25 Resolved

---

## Resolved Unknowns

| # | Unknown | Resolution | Confidence |
|---|---------|------------|------------|
| 1 | iOS 27 device support | A13+ minimum | VERIFIED |
| 2 | BadQuery on iOS 27 | Works on Beta 1-6 | VERIFIED |
| 3 | MobileGestalt keys | Stable across versions | VERIFIED |
| 4 | Dynamic Island subtypes | 2556, 2796, 2976, 2622, 2868, 2736 | VERIFIED |
| 5 | Device geometry | 130pt wide, 34pt tall | VERIFIED |
| 6 | Safe area values | 44pt top, 34pt bottom | VERIFIED |
| 7 | MCM functions | container_query_* family | VERIFIED |
| 8 | Sandbox escape | sandbox_extension_* family | VERIFIED |
| 9 | CacheData format | Binary offset-based | VERIFIED |
| 10 | CacheExtra format | Human-readable dict | VERIFIED |
| 11 | Path traversal | ../../../../ for system groups | VERIFIED |
| 12 | mond architecture | SwiftUI + ObjC bridge | VERIFIED |
| 13 | GestaltEdit architecture | ObjC + Swift | VERIFIED |
| 14 | Dynamic Peninsula features | Charging, music, timer, BT, DND | VERIFIED |
| 15 | Event detection APIs | NowPlayingInfoCenter, UIDevice | VERIFIED |
| 16 | UI overlay approach | UIWindow with windowLevel | VERIFIED |
| 17 | Beta 6 build number | 24A5418b | VERIFIED |
| 18 | Expected GA date | Mid-September 2026 | VERIFIED |
| 19 | Source architecture | 7 layers, proper separation | VERIFIED |
| 20 | State machine design | 4 states, event-driven | VERIFIED |

---

## Remaining Unknowns

| # | Unknown | Status | Risk |
|---|---------|--------|------|
| 21 | BadQuery C bridge integration | PENDING | Medium |
| 22 | Silent audio file generation | PENDING | Low |
| 23 | Timer detection implementation | PENDING | Low |
| 24 | Landscape rotation handling | PENDING | Low |
| 25 | Background termination recovery | PENDING | Medium |

---

## Risk Summary

- **HIGH Risk:** 0 unknowns
- **MEDIUM Risk:** 2 unknowns (BadQuery bridge, termination recovery)
- **LOW Risk:** 3 unknowns (audio file, timer, rotation)

---

**Overall:** SAFE to proceed to Phase 07
