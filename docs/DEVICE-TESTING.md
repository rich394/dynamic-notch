# Device Testing Guide

**Date:** 2026-08-22  
**Status:** UNVERIFIED — No device testing performed

---

## Current Status

**This code has NOT been tested on any device or simulator.**

All code remains UNVERIFIED until physical device testing occurs.

---

## Required Testing Environment

### Hardware

| Requirement | Minimum | Recommended |
|-------------|---------|-------------|
| Mac | MacBook Air M1 | MacBook Pro M2+ |
| iPhone | iPhone 11 | iPhone 11 Pro |
| Cable | Lightning USB | Lightning USB-C |
| iOS | 27.0 Beta | 27.0 GM |

### Software

| Requirement | Version |
|-------------|---------|
| macOS | Ventura 13.0+ |
| Xcode | 15.0+ (iOS 27 beta) |
| iOS | 27.0 Beta 6+ |

---

## Testing Steps

### Step 1: Build

```bash
# Open project
open DynamicNotch.xcodeproj

# Select team in Signing & Capabilities
# Select iPhone 11 as destination
# Build (Cmd+B)
```

### Step 2: Install

```bash
# Connect iPhone 11 via USB
# Select device in Xcode
# Run (Cmd+R)
```

### Step 3: Verify Launch

- [ ] App installs without error
- [ ] App launches without crash
- [ ] Notch appears at top center
- [ ] Notch matches physical notch size

### Step 4: Verify Geometry

| Device | Expected Width | Expected Height | Expected X |
|--------|----------------|-----------------|------------|
| iPhone 11 | ~130pt | ~44pt | Centered |
| iPhone 11 Pro | ~130pt | ~44pt | Centered |
| iPhone 11 Pro Max | ~130pt | ~44pt | Centered |

### Step 5: Verify Events

| Event | Trigger | Expected |
|-------|---------|----------|
| Music | Play music | Expand |
| Charging | Plug in charger | Expand |
| Bluetooth | Connect AirPods | Expand |

### Step 6: Verify Animation

- [ ] Collapse animation smooth
- [ ] Expand animation smooth
- [ ] No frame drops
- [ ] 60 FPS maintained

### Step 7: Verify Lifecycle

- [ ] App backgrounds correctly
- [ ] App foregrounds correctly
- [ ] Notch disappears on background
- [ ] Notch reappears on foreground

---

## Known Limitations

| Limitation | Impact | Workaround |
|------------|--------|------------|
| No device testing | Cannot verify | Acquire device |
| No Xcode | Cannot build | Use macOS |
| No simulator | Cannot simulate | Use device |

---

## Testing Checklist

### Build

- [ ] Clean build succeeds
- [ ] No compilation errors
- [ ] No warnings
- [ ] App icon displays

### Installation

- [ ] Installs on device
- [ ] No signing errors
- [ ] No provisioning errors

### Launch

- [ ] App launches
- [ ] No crash on launch
- [ ] Notch appears
- [ ] Notch positioned correctly

### Geometry

- [ ] iPhone 11 verified
- [ ] iPhone 11 Pro verified
- [ ] iPhone 11 Pro Max verified

### Events

- [ ] Music detection works
- [ ] Charging detection works
- [ ] Bluetooth detection works

### Animation

- [ ] Collapse smooth
- [ ] Expand smooth
- [ ] 60 FPS

### Lifecycle

- [ ] Background works
- [ ] Foreground works
- [ ] Lock works
- [ ] Unlock works

### Performance

- [ ] CPU < 5% idle
- [ ] RAM < 50MB
- [ ] No memory leaks

---

**Status:** DEVICE TESTING REQUIRED
