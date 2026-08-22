# Build Instructions

**Phase:** 10  
**Date:** 2026-08-22

---

## Prerequisites

- Xcode 15.0+
- iOS 17.0+ SDK (for building)
- iOS 27.0+ device (for testing)
- Apple Developer Account (for signing)

---

## Build Steps

### 1. Open Project

```bash
open DynamicNotch.xcodeproj
```

### 2. Select Target

- Select **DynamicNotch** scheme
- Select your development team in Signing & Capabilities

### 3. Build

```bash
# Command line build
xcodebuild -project DynamicNotch.xcodeproj \
           -scheme DynamicNotch \
           -configuration Debug \
           -destination 'generic/platform=iOS' \
           build
```

### 4. Run Tests

```bash
xcodebuild -project DynamicNotch.xcodeproj \
           -scheme DynamicNotchTests \
           -configuration Debug \
           -destination 'platform=iOS Simulator,name=iPhone 15' \
           test
```

---

## Build Configurations

| Configuration | Purpose | Optimization |
|---------------|---------|--------------|
| Debug | Development | -Onone |
| Release | Distribution | -O (whole module) |

---

## Known Build Issues

| Issue | Cause | Workaround |
|-------|-------|------------|
| Module not found | Missing source files | Ensure all files in src/ are added |
| Signing error | No development team | Add team in Xcode |
| iOS 27 SDK required | Targeting iOS 27 | Use Xcode 16+ beta |

---

## Dependencies

| Framework | Purpose | Required |
|-----------|---------|----------|
| UIKit | UI components | YES |
| MediaPlayer | Music detection | YES |
| CoreBluetooth | Bluetooth detection | YES |
| AVFoundation | Keep-alive audio | YES |
| WebKit | Respring mechanism | YES |

---

**Status:** Build configuration complete
