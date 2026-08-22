# Static Validation Report

**Date:** 2026-08-22  
**Method:** Manual code review (no compiler)  
**Files analyzed:** 12 (10 source, 1 test, 1 Xcode project)

---

## Files Analyzed

| File | Lines | Status |
|------|-------|--------|
| `src/DynamicNotch.swift` | ~80 | ✅ Structurally sound |
| `src/Core/CoreServices.swift` | ~120 | ✅ Structurally sound |
| `src/Core/DynamicNotchLogger.swift` | ~100 | ✅ Structurally sound |
| `src/Core/PersistenceManager.swift` | ~60 | ✅ Structurally sound |
| `src/Capability/DeviceIdentifier.swift` | 137 | ✅ Structurally sound |
| `src/StateMachine/NotchStateMachine.swift` | 107 | ✅ Structurally sound |
| `src/Geometry/NotchGeometry.swift` | 92 | ✅ Structurally sound |
| `src/EventRouter/EventRouter.swift` | 207 | ⚠️ Bluetooth discovery logic needs review |
| `src/UI/NotchWindow.swift` | 57 | ✅ Structurally sound |
| `src/UI/NotchViewController.swift` | 116 | ✅ Structurally sound |
| `tests/DynamicNotchTests.swift` | ~200 | ⚠️ Cannot verify on Windows |
| `DynamicNotch.xcodeproj/project.pbxproj` | 502 | ⚠️ Missing entry point file |

---

## Critical Issues (must fix before build)

### 1. No App Entry Point
**File:** Project-wide  
**Impact:** Compilation fails immediately  
**Fix:** Add `@main` struct or `main.swift` + AppDelegate (see MAC-BUILD-CHECKLIST.md)

### 2. Coordinator Not Wired
**File:** `src/DynamicNotch.swift`  
**Impact:** Window never transitions between collapsed/expanded states  
**Fix:** Add `stateMachine.onStateChange` closure in `start()`

---

## Medium Issues (fix when convenient)

### 3. Bluetooth "Connected" Misnomer
**File:** `src/EventRouter/EventRouter.swift:198`  
**Impact:** `didDiscover` fires for nearby advertising peripherals, not just connected ones. The `_connectedDevices` array may contain devices that aren't actually connected.  
**Fix:** Use `didConnect` callback instead of `didDiscover`, or rename to `_discoveredDevices`.

### 4. Hardcoded Geometry
**File:** `src/Geometry/NotchGeometry.swift:39`  
**Impact:** `notchWidth = 130` may not match all devices exactly.  
**Fix:** Validate on real devices, potentially use device-specific values.

### 5. Double Queue Dispatch
**File:** `src/EventRouter/EventRouter.swift:82,88,119,125,158,171`  
**Impact:** EventRouter dispatches to `DispatchQueue.main`, then StateMachine acquires its own queue lock. Not a crash, but wasteful threading.  
**Fix:** Have EventRouter call `stateMachine.processEvent()` directly (StateMachine is already thread-safe).

---

## Low Issues (document and defer)

### 6. Orphaned Info.plist
**File:** `DynamicNotch/Info.plist`  
**Impact:** None — Xcode uses `GENERATE_INFOPLIST_FILE = YES` and ignores this file.  
**Fix:** Delete the file or remove it from disk to avoid confusion.

### 7. No Entitlements File
**Impact:** Bluetooth works without entitlements for development, but App Store submission may require `com.apple.developer.bluetooth` entitlement.  
**Fix:** Create `DynamicNotch.entitlements` with Bluetooth entitlement when ready for App Store.

---

## Thread Safety Analysis

| Component | Pattern | Verified |
|-----------|---------|----------|
| DynamicNotchLogger | `concurrentQueue` + `.barrier` write | ✅ |
| NotchStateMachine | `concurrentQueue` + `.barrier` write | ✅ |
| EventRouter | `concurrentQueue` + `.barrier` write | ✅ |
| State callbacks | `DispatchQueue.main.async` | ✅ |
| Memory | `[weak self]` in all closures | ✅ |

---

## API Availability

| API | Framework | iOS Version | Status |
|-----|-----------|-------------|--------|
| `MPNowPlayingInfoCenter` | MediaPlayer | 7.0+ | ✅ Available |
| `UIDevice.batteryState` | UIKit | 2.0+ | ✅ Available |
| `CBCentralManager` | CoreBluetooth | 5.0+ | ✅ Available |
| `UIWindow` | UIKit | 2.0+ | ✅ Available |
| `UIScene` | UIKit | 13.0+ | ✅ Available |
| `UserDefaults` | Foundation | 2.0+ | ✅ Available |

---

## Verdict

**Source quality:** Good — thread-safe, memory-safe, no force unwraps in critical paths.  
**Build readiness:** NEEDS 2 FIXES (entry point + coordinator wiring).  
**Device readiness:** BLOCKED — all device testing requires macOS + physical iPhone.
