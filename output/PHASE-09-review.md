# PHASE-09 Code Review

**Phase:** 09  
**Agent:** Code Reviewer  
**Date:** 2026-08-22  
**Status:** COMPLETE

---

## Review Summary

Reviewed all source code, tests, architecture, and research. Found **3 CRITICAL**, **5 HIGH**, **7 MEDIUM**, **4 LOW** issues.

---

## Findings

### CRITICAL Issues

#### CRITICAL-001: Syntax Error in Logger

**File:** `src/Core/DynamicNotchLogger.swift`  
**Line:** 12  
**Problem:** `private varrwLock = os_unfair_lock()` - invalid syntax, unused variable  
**Evidence:** Code review shows this is a typo  
**Impact:** Will not compile  
**Recommended Fix:** Remove unused variable

#### CRITICAL-002: Syntax Error in StateMachine

**File:** `src/StateMachine/NotchStateMachine.swift`  
**Line:** 31  
**Problem:** `private varrwLock = os_unfair_lock()` - invalid syntax, unused variable  
**Evidence:** Code review shows this is a typo  
**Impact:** Will not compile  
**Recommended Fix:** Remove unused variable

#### CRITICAL-003: Invalid Silent Audio File

**File:** `src/Core/CoreServices.swift`  
**Line:** 96-116  
**Problem:** Writing raw `UInt16` zeros doesn't create valid M4A audio  
**Evidence:** M4A requires proper container format (AAC in MPEG-4)  
**Impact:** AVAudioPlayer will fail to load file, keep-alive won't work  
**Recommended Fix:** Use a pre-recorded silent audio file or generate proper M4A

---

### HIGH Issues

#### HIGH-001: Deprecated UIWebView

**File:** `src/Core/CoreServices.swift`  
**Line:** 130  
**Problem:** `UIWebView` deprecated in iOS 12, removed in iOS 15  
**Evidence:** Apple documentation  
**Impact:** Will not compile on iOS 15+  
**Recommended Fix:** Use `WKWebView` or remove respring functionality

#### HIGH-002: Hard-coded Notch Width

**File:** `src/Geometry/NotchGeometry.swift`  
**Line:** 39  
**Problem:** `notchWidth: CGFloat = 130` - not derived from device data  
**Evidence:** Research shows notch width varies by device  
**Impact:** Incorrect positioning on some devices  
**Recommended Fix:** Calculate from safe area or device model

#### HIGH-003: No Bluetooth Permission Check

**File:** `src/EventRouter/EventRouter.swift`  
**Line:** 130-142  
**Problem:** Starts Bluetooth scan without checking authorization  
**Evidence:** CoreBluetooth requires CBManagerAuthorization  
**Impact:** May crash or fail silently  
**Recommended Fix:** Check `CBCentralManager.authorization` before scanning

#### HIGH-004: Scene Type Not Verified

**File:** `src/DynamicNotch.swift`  
**Line:** 59  
**Problem:** `connectedScenes.first` may not be UIWindowScene  
**Evidence:** UIApplication.connectedScenes can contain non-window scenes  
**Impact:** May create window in wrong scene  
**Recommended Filter:** Filter for active UIWindowScene instances

#### HIGH-005: No Xcode Project

**File:** Project root  
**Problem:** No `.xcodeproj` or `Package.swift` file  
**Evidence:** File listing shows only source files  
**Impact:** Cannot build or test on device  
**Recommended Fix:** Create Xcode project or Swift Package

---

### MEDIUM Issues

#### MEDIUM-001: Unused Variable

**File:** `src/UI/NotchViewController.swift`  
**Line:** 7  
**Problem:** `currentConstraints` declared but never used  
**Evidence:** Code review  
**Impact:** Minor code smell  
**Recommended Fix:** Remove unused variable

#### MEDIUM-002: Deprecated UIScreen.main

**File:** `src/Capability/DeviceIdentifier.swift`  
**Line:** 74  
**Problem:** `UIScreen.main` deprecated in iOS 16  
**Evidence:** Apple documentation  
**Impact:** Deprecation warning  
**Recommended Fix:** Use window scene's screen

#### MEDIUM-003: State Transition Not Validated

**File:** `src/StateMachine/NotchStateMachine.swift`  
**Problem:** No validation of invalid state transitions  
**Evidence:** Code review  
**Impact:** May enter unexpected states  
**Recommended Fix:** Add state transition validation

#### MEDIUM-004: Missing Project Configuration

**File:** Project root  
**Problem:** No Info.plist, no build settings  
**Evidence:** File listing  
**Impact:** Cannot configure app permissions  
**Recommended Fix:** Add proper project configuration

#### MEDIUM-005: No Memory Leak Tests

**File:** `tests/DynamicNotchTests.swift`  
**Problem:** No tests for retain cycles or memory leaks  
**Evidence:** Test review  
**Impact:** May have memory issues in production  
**Recommended Fix:** Add XCTestMemoryLeaks tests

#### MEDIUM-006: Geometry Not Device-Specific

**File:** `src/Geometry/NotchGeometry.swift`  
**Problem:** Uses same geometry for all devices  
**Evidence:** Research shows iPhone 11/11 Pro/11 Pro Max have different screen sizes  
**Impact:** Incorrect positioning on some devices  
**Recommended Fix:** Add device-specific geometry data

#### MEDIUM-007: No Scene Lifecycle Tests

**File:** `tests/DynamicNotchTests.swift`  
**Problem:** No tests for scene disconnect/reconnect  
**Evidence:** Test review  
**Impact:** Unknown behavior during scene transitions  
**Recommended Fix:** Add scene lifecycle tests

---

### LOW Issues

#### LOW-001: Magic Numbers

**File:** Multiple files  
**Problem:** Hard-coded values without documentation  
**Evidence:** 130pt notch width, 144pt expanded height  
**Impact:** Maintainability  
**Recommended Fix:** Define as constants with documentation

#### LOW-002: No Build Script

**File:** Project root  
**Problem:** No build script or CI configuration  
**Evidence:** File listing  
**Impact:** No automated testing  
**Recommended Fix:** Add build script

#### LOW-003: Test Import May Fail

**File:** `tests/DynamicNotchTests.swift`  
**Line:** 2  
**Problem:** `@testable import DynamicNotch` requires matching module name  
**Evidence:** Xcode project convention  
**Impact:** Tests may not compile  
**Recommended Fix:** Ensure module name matches target

#### LOW-004: No Documentation Comments

**File:** Multiple files  
**Problem:** Missing documentation comments  
**Evidence:** Code review  
**Impact:** Maintainability  
**Recommended Fix:** Add documentation comments

---

## Verification Questions

### Is there any API being assumed without evidence?

**Yes:**
1. `MPNowPlayingInfoCenter` - documented by Apple ✓
2. `UIDevice.batteryState` - documented by Apple ✓
3. `CBCentralManager` - documented by Apple ✓
4. `UIWindow` overlay - documented by Apple ✓

**No undocumented APIs assumed.**

### Is there code that compiles but cannot run in production?

**Yes:**
1. `UIWebView` - removed in iOS 15
2. Silent audio file generation - invalid format
3. No Xcode project - cannot build

### Is there prototype code being treated as production?

**Yes:**
1. Geometry calculations use hard-coded values
2. No actual MobileGestalt integration
3. No actual BadQuery integration

### Is there logic that depends on simulator/mock?

**No** - all code uses real iOS APIs.

### Will SpringBoard restart/respring/reboot cause issues?

**Yes:**
1. `respring()` uses `fatalError` which kills the app
2. No state persistence across app restart
3. No recovery mechanism

### Will Dynamic Notch crash SpringBoard?

**No** - the app runs in its own process.

### Is the geometry actually correct for the physical notch?

**Partially:**
1. Notch width (130pt) is approximate
2. Safe area (44pt top) is correct for iPhone 11 series
3. Notch height derived from safe area

### Is BadQuery actually needed?

**No for basic features** - music, charging, bluetooth detection use public APIs.
**Yes for MobileGestalt** - if we want to spoof Dynamic Island capability.

### Do the 30 tests reflect runtime behavior?

**Partially:**
1. State machine tests - YES
2. Geometry tests - YES (simulator only)
3. Event router tests - NO (no actual events)
4. Thread safety tests - YES

---

## Critical/High Issues to Fix

1. Remove unused `varrwLock` variables (CRITICAL-001, CRITICAL-002)
2. Fix silent audio file generation (CRITICAL-003)
3. Replace `UIWebView` with `WKWebView` or remove (HIGH-001)
4. Add Bluetooth permission check (HIGH-003)
5. Create Xcode project (HIGH-005)

---

**Phase 09: REVIEW COMPLETE**
