# iOS 27 Compatibility Matrix

**Phase:** 03  
**Agent:** iOS 27 Analyst  
**Date:** 2026-08-22

---

## iOS 27 Beta Timeline

| Version | Build | Date | Type |
|---------|-------|------|------|
| Beta 1 | 24A5355q | June 8 | Developer |
| Beta 2 | 24A5370h | June 22 | Developer |
| Beta 3 | 24A5380h | July 6 | Developer |
| Public Beta 1 | 24A5380h | July 13 | Public |
| Beta 4 | 24A5390f | July 20 | Developer |
| Public Beta 2 | 24A5390f | July 22 | Public |
| Beta 5 | 24A5408d | August 10 | Developer |
| Public Beta 3 | 24A5408d | August 11 | Public |
| Beta 6 | 24A5418b | August 17 | Developer |
| Public Beta 4 | 24A5418b | August 17 | Public |
| Beta 7 | TBD | Late August | Developer |
| RC | TBD | Early September | Both |
| **GA** | **TBD** | **Mid-September** | **Public** |

---

## Device Support

### Supported (iOS 27)

| Device | Chip | Status |
|--------|------|--------|
| iPhone 11 | A13 | SUPPORTED |
| iPhone 11 Pro | A13 | SUPPORTED |
| iPhone 11 Pro Max | A13 | SUPPORTED |
| iPhone 12 series | A14 | SUPPORTED |
| iPhone 13 series | A15 | SUPPORTED |
| iPhone SE (3rd gen) | A15 | SUPPORTED |
| iPhone 14 series | A16 | SUPPORTED |
| iPhone 14 Pro/Max | A16 | SUPPORTED (Dynamic Island) |
| iPhone 15 series | A16/A17 Pro | SUPPORTED |
| iPhone 16 series | A18/A18 Pro | SUPPORTED (Dynamic Island) |
| iPhone 17 series | A19/A19 Pro | SUPPORTED (Dynamic Island) |

### NOT Supported

| Device | Chip | Last iOS | Reason |
|--------|------|----------|--------|
| iPhone XS | A12 | iOS 26 | Chip too old |
| iPhone XS Max | A12 | iOS 26 | Chip too old |
| iPhone XR | A12 | iOS 26 | Chip too old |

---

## Our Target Devices

| Device | Chip | Screen (pt) | Scale | Notch |
|--------|------|-------------|-------|-------|
| iPhone 11 | A13 | 896x414 | @2x | YES |
| iPhone 11 Pro | A13 | 812x375 | @3x | YES |
| iPhone 11 Pro Max | A13 | 896x414 | @3x | YES |

**Safe Area:** 44pt top, 34pt bottom (all three devices)

---

## Known Issues (Beta 6)

| Issue | Severity | Impact |
|-------|----------|--------|
| Battery drain | MEDIUM | Background monitoring |
| App crashes | LOW | Banking/2FA only |
| Bluetooth disconnects | LOW | Device detection |
| Overheating | LOW | Temporary |
| Liquid Glass bugs | LOW | Our UI |

---

## Risk Assessment

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| BadQuery patched | LOW | HIGH | CMG fallback |
| MG key changes | LOW | MEDIUM | Stable keys |
| Private API deprecated | LOW | HIGH | Public APIs |
| Overlay restrictions | MEDIUM | HIGH | UIWindow test |
| Background limits | MEDIUM | MEDIUM | Audio trick |

---

## Beta 6 Notes

- Build: 24A5418b
- Size: 2.2 GB
- Focus: Bug fixes, performance
- No new API changes

---

**Status:** COMPATIBLE - All target devices supported
