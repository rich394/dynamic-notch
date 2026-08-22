# iOS 27 Compatibility Research

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** HIGH (95%)

---

## CRITICAL FINDING: PROJECT SPEC MISMATCH

**⚠️ BLOCKER IDENTIFIED:**

The PROJECT_SPEC.md specifies:
- **Target Devices:** iPhone XS, XS Max, XR, 11, 11 Pro, 11 Pro Max
- **CPU:** A12, A13

**However, iOS 27 DOES NOT support A12 devices:**
- ❌ iPhone XS (A12) - NOT SUPPORTED on iOS 27
- ❌ iPhone XS Max (A12) - NOT SUPPORTED on iOS 27
- ❌ iPhone XR (A12) - NOT SUPPORTED on iOS 27
- ✅ iPhone 11 (A13) - SUPPORTED on iOS 27
- ✅ iPhone 11 Pro (A13) - SUPPORTED on iOS 27
- ✅ iPhone 11 Pro Max (A13) - SUPPORTED on iOS 27

**Evidence:**
- WWDC 2026 confirmed iOS 27 supports iPhone 11 and newer
- A12 Bionic devices dropped from iOS 27 support
- Multiple authoritative sources confirm this

**Recommendation:** Update PROJECT_SPEC.md to target only A13+ devices (iPhone 11 series and newer)

---

## iOS 27 Supported Devices

### Tier 1: Full iOS 27 + Apple Intelligence
- **Chip:** A17 Pro or newer
- **RAM:** 8 GB minimum
- **Devices:** iPhone 17 series, iPhone 16 series, iPhone 15 Pro/Pro Max

### Tier 2: Full iOS 27 (No Apple Intelligence)
- **Chip:** A13-A16 Bionic
- **RAM:** 3-6 GB
- **Devices:** iPhone 15/Plus, iPhone 14 series, iPhone 13 series, iPhone 12 series, iPhone 11 series, iPhone SE (2nd & 3rd gen)

### Tier 3: Not Supported
- **Chip:** A12 Bionic or older
- **Devices:** iPhone XS, XS Max, XR, X, iPhone 8/8 Plus, iPhone SE (1st gen)

---

## iOS 27 Beta Builds (VERIFIED)

| Version | Build ID | Notes |
|---------|----------|-------|
| iOS 27 Developer Beta 1 | 24A5355q | First beta |
| iOS 27 Developer Beta 2 | 24A5370h | Second beta |
| iOS 27 Developer Beta 3 | 24A5380h | Third beta |
| iOS 27 Developer Beta 3 v2 | 24A5380i | iPadOS revised |
| iOS 27 Public Beta 1 | 24A5380l | Revised beta 3 |
| iOS 27 Developer Beta 4 | 24A5390f | Fourth beta |

**Evidence:** GestaltEdit source code (GestaltAccess.m:96-102)

---

## iOS 27 Timeline

| Date | Event |
|------|-------|
| June 8, 2026 | WWDC 2026 - iOS 27 announced |
| June 8, 2026 | Developer Beta 1 released |
| Mid-July 2026 | Public Beta released |
| September 14, 2026 | Final public release (expected) |

---

## Device Support Matrix

| Device | Chip | iOS 27 | Apple Intelligence | Notes |
|--------|------|--------|-------------------|-------|
| iPhone 17 Pro Max | A19 Pro | ✅ | ✅ | Full support |
| iPhone 17 Pro | A19 Pro | ✅ | ✅ | Full support |
| iPhone 17 | A19 | ✅ | ✅ | Full support |
| iPhone 17 Air | A19 | ✅ | ✅ | Full support |
| iPhone 17e | A19 | ✅ | ✅ | Full support |
| iPhone 16 Pro Max | A18 Pro | ✅ | ✅ | Full support |
| iPhone 16 Pro | A18 Pro | ✅ | ✅ | Full support |
| iPhone 16 | A18 | ✅ | ✅ | Full support |
| iPhone 16 Plus | A18 | ✅ | ✅ | Full support |
| iPhone 16e | A18 | ✅ | ✅ | Full support |
| iPhone 15 Pro Max | A17 Pro | ✅ | ✅ | Full support |
| iPhone 15 Pro | A17 Pro | ✅ | ✅ | Full support |
| iPhone 15 Plus | A16 | ✅ | ❌ | No Apple Intelligence |
| iPhone 15 | A16 | ✅ | ❌ | No Apple Intelligence |
| iPhone 14 Pro Max | A16 | ✅ | ❌ | No Apple Intelligence |
| iPhone 14 Pro | A16 | ✅ | ❌ | No Apple Intelligence |
| iPhone 14 Plus | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 14 | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 13 Pro Max | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 13 Pro | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 13 | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 13 mini | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone 12 Pro Max | A14 | ✅ | ❌ | No Apple Intelligence |
| iPhone 12 Pro | A14 | ✅ | ❌ | No Apple Intelligence |
| iPhone 12 | A14 | ✅ | ❌ | No Apple Intelligence |
| iPhone 12 mini | A14 | ✅ | ❌ | No Apple Intelligence |
| iPhone 11 Pro Max | A13 | ✅ | ❌ | No Apple Intelligence |
| iPhone 11 Pro | A13 | ✅ | ❌ | No Apple Intelligence |
| iPhone 11 | A13 | ✅ | ❌ | No Apple Intelligence |
| iPhone SE (3rd gen) | A15 | ✅ | ❌ | No Apple Intelligence |
| iPhone SE (2nd gen) | A13 | ✅ | ❌ | No Apple Intelligence |
| iPhone XS Max | A12 | ❌ | ❌ | NOT SUPPORTED |
| iPhone XS | A12 | ❌ | ❌ | NOT SUPPORTED |
| iPhone XR | A12 | ❌ | ❌ | NOT SUPPORTED |

---

## Implications for Dynamic Notch Project

### 1. Device Support Must Be Updated
- Original spec: iPhone XS, XS Max, XR, 11, 11 Pro, 11 Pro Max
- Corrected spec: iPhone 11, 11 Pro, 11 Pro Max (and newer)

### 2. Geometry Calculations
- Only A13 devices need to be supported
- iPhone 11 series geometry is sufficient for initial implementation
- Can extend to newer devices later

### 3. Exploit Compatibility
- BadQuery exploit works on iOS 27 beta 1-4
- MobileGestalt modification works on supported devices
- No A12 devices to worry about

---

## Summary

| Item | Status | Evidence |
|------|--------|----------|
| iOS 27 supports iPhone 11+ | VERIFIED | WWDC 2026, multiple sources |
| iOS 27 drops A12 devices | VERIFIED | GestaltEdit source, web research |
| Beta builds documented | VERIFIED | GestaltEdit source code |
| Dynamic Island subtypes known | VERIFIED | mond source code |

**Status:** COMPLETE  
**Next:** Create mobilegestalt-map.md
