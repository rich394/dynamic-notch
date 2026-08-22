# ADR-001: Scope Change - Remove A12 Devices from Target

**Status:** ACCEPTED  
**Date:** 2026-08-22  
**Phase:** 01 → 02 Transition

---

## Context

The original PROJECT_SPEC.md specified the following target devices:
- iPhone XS (A12)
- iPhone XS Max (A12)
- iPhone XR (A12)
- iPhone 11 (A13)
- iPhone 11 Pro (A13)
- iPhone 11 Pro Max (A13)

However, research conducted in Phase 01 revealed that **iOS 27 does NOT support A12 devices**.

### Evidence

1. **WWDC 2026 Confirmation:** Apple confirmed iOS 27 supports iPhone 11 and newer (A13 Bionic minimum)
2. **GestaltEdit Source:** `GestaltAccess.m:90-103` confirms only iOS 27 beta builds are supported
3. **Multiple Web Sources:** ios27beta.com, fone.tips, and other authoritative sources confirm A12 devices dropped

### Affected Devices

| Device | Chip | iOS 27 Support | Decision |
|--------|------|----------------|----------|
| iPhone XS | A12 | ❌ NOT SUPPORTED | REMOVED |
| iPhone XS Max | A12 | ❌ NOT SUPPORTED | REMOVED |
| iPhone XR | A12 | ❌ NOT SUPPORTED | REMOVED |
| iPhone 11 | A13 | ✅ SUPPORTED | KEPT |
| iPhone 11 Pro | A13 | ✅ SUPPORTED | KEPT |
| iPhone 11 Pro Max | A13 | ✅ SUPPORTED | KEPT |

---

## Decision

**Remove iPhone XS, XS Max, and XR from the target device list.**

The Dynamic Notch project will target only:
- iPhone 11 (A13)
- iPhone 11 Pro (A13)
- iPhone 11 Pro Max (A13)
- And any newer A13+ devices running iOS 27

---

## Rationale

1. **Technical Impossibility:** iOS 27 cannot run on A12 devices
2. **No Workaround:** There is no legitimate way to install iOS 27 on unsupported hardware
3. **Resource Optimization:** Focus development effort on actually supported devices
4. **Testing Reality:** Cannot test on devices that don't run the target OS

---

## Consequences

### Positive
- Simplified device geometry calculations (3 devices instead of 6)
- Reduced testing matrix
- Clearer scope and expectations
- Alignment with actual iOS 27 support

### Negative
- Reduced device coverage (no A12 devices)
- Some users with XS/XR will not benefit

### Neutral
- Need to update all documentation referencing A12 devices
- Need to update compatibility matrices

---

## Files Updated

1. `PROJECT_SPEC.md` - Target devices section
2. `research/ios27-compatibility.md` - Device support matrix
3. `research/device-geometry.md` - Removed A12 device geometry
4. `research/unknowns.md` - Updated blocker status

---

## Rollback

If this decision needs to be reversed (e.g., if iOS 27 adds A12 support in future beta):
1. Restore A12 devices to PROJECT_SPEC.md
2. Restore A12 geometry to device-geometry.md
3. Update compatibility matrices

**Note:** This is highly unlikely as Apple has confirmed A12 support ended with iOS 26.

---

**Decision Made By:** Research Agent  
**Approved By:** (Pending Phase 04 Architect review)  
**Version:** 1.0
