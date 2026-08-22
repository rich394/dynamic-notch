# SIMULATOR VALIDATION

**Date:** 2026-08-22
**Status:** NOT PERFORMED — No macOS/Xcode available

---

## Simulator Test Plan

If macOS VM were running with Xcode:

### Test 1: List Simulators
```bash
xcrun simctl list devices
```
Expected: iPhone 15, iPhone 15 Pro, etc. listed

### Test 2: Boot Simulator
```bash
xcrun simctl boot "iPhone 15"
```

### Test 3: Build and Run
```bash
xcodebuild -scheme DynamicNotch \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build
```

### Test 4: UI Verification
- App launches in Simulator
- Notch window appears at top of screen
- Collapsed state visible (small rounded rectangle)
- No crash on launch

---

## Known Limitations in Simulator

| Feature | Simulator Behavior | Real Device Difference |
|---------|-------------------|----------------------|
| Music detection | Mock data only | Real MPNowPlayingInfoCenter |
| Charging detection | Always "unplugged" | Real UIDevice.batteryState |
| Bluetooth detection | Not available | Real CBCentralManager |
| Background audio | Limited | Real background execution |
| Geometry | Generic notch | iPhone 11 specific notch |
| SpringBoard | Not real | Real SpringBoard |

---

## What Simulator CAN Verify

- App compiles and links correctly
- Entry point works (app launches)
- UIWindow overlay created
- Basic state transitions (collapsed ↔ expanded)
- No crash on launch
- No memory warnings

## What Simulator CANNOT Verify

- iPhone 11 notch geometry
- Real event detection
- Background keep-alive
- 60 FPS on real hardware
- Memory usage on real device

---

**Status:** NOT PERFORMED — NO macOS/XCODE AVAILABLE
