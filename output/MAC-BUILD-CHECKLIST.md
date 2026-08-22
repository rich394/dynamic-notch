# MAC BUILD CHECKLIST

**Purpose:** Step-by-step checklist for building Dynamic Notch on macOS with Xcode.
**Prerequisite:** Copy `E:\dynamic-notch\` to macOS (AirDrop, USB, or cloud).

---

## Pre-Build (5 min)

- [ ] Copy entire `dynamic-notch/` folder to Mac
- [ ] Open Terminal, `cd` to the project root
- [ ] Verify all files present:
  ```bash
  find src/ -name "*.swift" | wc -l  # Should be 12
  find tests/ -name "*.swift" | wc -l  # Should be 1
  ls DynamicNotch.xcodeproj/project.pbxproj  # Should exist
  ls src/App/main.swift src/App/AppDelegate.swift  # Entry point exists
  ```

## Build (5 min)

1. Open `DynamicNotch.xcodeproj` in Xcode
2. Select DynamicNotch scheme
3. Select connected iPhone 11/11 Pro/11 Pro Max
4. `Cmd+R` to build and run
5. Expect: Build succeeds, app launches, notch overlay appears at top of screen

**No pre-build fixes needed.** Both critical fixes (entry point + coordinator wiring) have been applied.

## First Device Test (15 min)

| Test | Action | Expected |
|------|--------|----------|
| App launches | Open app | Notch visible at top of screen |
| Collapsed state | Default state | Small rounded rectangle, ~130pt wide |
| Music expand | Play music | Notch expands, shows title/artist |
| Music collapse | Stop music | Notch collapses back |
| Charging expand | Plug in charger | Notch expands, shows battery |
| Charging collapse | Unplug charger | Notch collapses |
| Bluetooth expand | Connect AirPods | Notch expands, shows device name |
| Background | Press home | Notch still visible (if background audio active) |
| Memory | Check Instruments | No leaks in 60 seconds |

## Post-Validation

- [ ] All tests pass -> update `output/DEVICE-VALIDATION.md` from UNVERIFIED to PASS
- [ ] Update `output/RELEASE-READINESS.md` status
- [ ] Run 30 unit tests: `Cmd+U` in Xcode
- [ ] Test on all 3 devices if available (iPhone 11, 11 Pro, 11 Pro Max)

---

**Estimated total time:** 25-35 minutes
