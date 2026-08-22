# Research: Xcode in dockur/macos VM

**Date:** 2026-08-22
**Sources:** dockur/macos docs, Apple Developer docs, VM community reports

---

## 1. Can Xcode Run in dockur/macos?

**Status:** LIKELY (for building .app only)

**Evidence:**
- dockur/macos runs macOS Ventura/Sonoma/Sequoia via OpenCore
- Xcode runs on these macOS versions
- Community reports confirm Xcode runs in QEMU macOS VMs
- No Apple T2/Secure Enclave requirement for Xcode itself

**Caveats:**
- Performance will be slow (nested virtualization)
- GPU acceleration experimental (`GPU=Y`)
- No hardware keyboard/mouse input lag acceptable for coding

---

## 2. Xcode Device Recognition in VMs

### What Xcode needs to see an iPhone:

1. **usbmuxd** running inside macOS VM
2. **iPhone USB interface** properly passed through
3. **Trust pairing** completed
4. **iOS Device Support** files downloaded

### In a VM environment:

| Requirement | Native Mac | VM (direct USB) | VM (USB/IP) | dockur/macos |
|-------------|-----------|-----------------|-------------|--------------|
| usbmuxd | N/A | Auto | Auto | Auto (inside VM) |
| USB interface | Direct | QEMU passthrough | Network bridge | Unknown |
| Trust pairing | On device | On device | On device | On device |
| iOS Device Support | Auto-download | Auto-download | Auto-download | Auto-download |

### Known issues in VMs:

1. **USB 3.0 vs 2.0**: iPhone requires USB 2.0 (EHCI). QEMU xHCI often fails.
2. **Driver conflicts**: Host usbmuxd claims device before QEMU can. Requires udev rules (Linux only).
3. **Mode switches**: iPhone changes PID on recovery/DFU. Fixed ARGUMENTS break.
4. **Composite device**: iPhone has multiple USB interfaces. Each must be handled correctly.
5. **libusb errors**: `BUSY` error when host driver holds device.

---

## 3. Xcode + iPhone in dockur/macos (Specific)

### Theoretical path:

```
iPhone (USB) 
  → usbipd (Windows) 
    → WSL2 
      → Docker container 
        → /dev/bus/usb 
          → QEMU usb-host 
            → macOS VM usbmuxd 
              → Xcode
```

### Actual status:

| Step | Status | Blocker |
|------|--------|---------|
| iPhone → usbipd | VERIFIED | None |
| usbipd → WSL2 | VERIFIED | None |
| WSL2 → Docker | UNKNOWN | /dev/bus/usb may not exist |
| Docker → QEMU | NOT POSSIBLE | No confirmed USB passthrough reports |
| QEMU → macOS | NOT POSSIBLE | No confirmed reports |
| macOS → Xcode | NOT POSSIBLE | Requires all above |

### Community evidence:

- **dockur/macos Issue #120**: User attempted iPhone passthrough on Windows. No confirmation of success.
- **arindas/mac-on-linux-with-qemu Issue #25**: iPhone passthrough works on Linux QEMU with driver unbinding. Not applicable to Docker/Windows.
- **Proxmox forum (2025)**: iPhone USB passthrough to macOS VM — Xcode does NOT detect iPad. USB works for keyboard/mouse only.
- **StackOverflow (2018)**: iPhone passthrough to QEMU — `libusb_set_configuration: -6 [BUSY]` error.

---

## 4. What Xcode CAN Do Without iPhone

In dockur/macos (if macOS installs successfully):

| Task | Status | Notes |
|------|--------|-------|
| Open project | YES | Copy project via shared folder |
| Build .app | YES | `xcodebuild` or Cmd+B |
| Run in Simulator | YES | iOS Simulator included in Xcode |
| Run on iPhone | NOT POSSIBLE | USB passthrough not working |
| Profile with Instruments | PARTIAL | CPU/memory profiling works |
| UI Testing | SIMULATOR ONLY | No real device |

---

## 5. Build-Only Workflow (Partial Solution)

If the goal is ONLY to build the .app (not install on device):

1. Install macOS in dockur/macos (2-3 hours)
2. Install Xcode via `xcode-select --install` or App Store (~12GB)
3. Copy DynamicNotch project to VM via shared folder
4. Open in Xcode, build (Cmd+B)
5. Export .ipa or .app

**This would verify:**
- Clean build succeeds
- No compilation errors
- Unit tests pass

**This would NOT verify:**
- iPhone geometry
- Device runtime behavior
- 60 FPS animation
- Background keep-alive

---

## 6. Verdict

| Goal | Status | Path |
|------|--------|------|
| Run macOS in Docker on Windows | VERIFIED | dockur/macos + WSL2 |
| Install Xcode in macOS VM | LIKELY | App Store or xcode-select |
| Build DynamicNotch .app | LIKELY | xcodebuild in VM |
| Run on iPhone via USB | NOT POSSIBLE | USB passthrough fails |
| Full Phase 12 validation | NOT POSSIBLE | Requires real device |
