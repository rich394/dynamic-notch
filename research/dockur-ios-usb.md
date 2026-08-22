# Research: dockur/macos + iPhone USB Passthrough

**Date:** 2026-08-22
**Sources:** dockur/macos README, GitHub Issues, Docker Desktop docs, QEMU docs, community reports

---

## 1. Architecture Chain (Windows → iPhone)

```
Windows 11 Host
  └─ Docker Desktop (WSL2 backend)
       └─ dockur/macos container (Ubuntu/Alpine)
            └─ QEMU (inside container)
                 └─ macOS VM (OpenCore)
                      └─ Xcode
                           └─ iPhone 11 (USB)
```

USB must traverse 5 layers. Each layer is a potential failure point.

---

## 2. USB Passthrough Methods

### Method A: QEMU usb-host (dockur/macos native)

**Source:** dockur/macos README FAQ

```yaml
environment:
  ARGUMENTS: "-device usb-host,vendorid=0x05ac,productid=0x12a8"
devices:
  - /dev/bus/usb
```

**Status:** NOT POSSIBLE on Windows Docker Desktop

**Reason:**
- Requires `/dev/bus/usb` — Linux device filesystem
- Docker Desktop on Windows uses WSL2 backend — no direct USB device access
- `/dev/bus/usb` does not exist in Docker Desktop Windows containers
- dockur/macos README USB FAQ is written for Linux hosts only

### Method B: usbipd-win + USB/IP → WSL2 → Docker

**Source:** dockur/macos Issue #120, Docker Desktop docs

Steps:
1. `usbipd list` — find iPhone (VID:PID 05ac:12a8)
2. `usbipd bind --busid 1-1` — share device
3. `usbipd attach --wsl --busid 1-1` — attach to WSL2
4. Inside WSL2: `lsusb` — verify iPhone visible
5. Pass `/dev/bus/usb` into dockur/macos container

**Status:** LIKELY (USB visible in container) → UNKNOWN (whether QEMU can claim it)

**Evidence from Issue #120 (firmanjml, 2025-05-31):**
- iPhone successfully appeared in WSL2 via usbipd
- `lsusb` in WSL2 showed: `05ac:12a8 Apple, Inc. iPhone 5/5C/5S/6/SE/7/8/X/XR`
- Started dockur/macos with USB passthrough ARGUMENTS
- Container logs showed boot errors (unrelated to USB)
- **No confirmation that macOS VM or Xcode saw the iPhone**

**Key problem:** Even if USB reaches the Docker container, QEMU must claim the device from the host driver. On Windows/WSL2, the USB stack is different from Linux.

### Method C: Docker Desktop USB/IP (native)

**Source:** Docker Desktop 4.35.0+ docs

```bash
# Inside privileged container
nsenter -t 1 -m
usbip list -r host.docker.internal
usbip attach -r host.docker.internal -d <busid>
```

**Status:** NOT POSSIBLE for this use case

**Reason:**
- USB/IP works for simple USB devices (HID, storage, serial)
- iPhone is a complex multi-interface composite device
- iPhone changes USB product ID when switching modes (normal → recovery → DFU)
- usbmuxd claims the device on the host, preventing USB/IP from exporting it
- Docker docs warn: "Docker can't guarantee every possible USB device works"

### Method D: Mobile Device Relay Extension

**Source:** Docker Hub (aluedeke/mobile-docker-extension)

```
Bridges the usbmuxd socket to Docker containers,
enabling tools like go-ios, pymobiledevice3,
and libimobiledevice to communicate with
USB-connected iOS devices.
```

**Status:** UNKNOWN for dockur/macos

**Reason:**
- Extension bridges usbmuxd protocol, not raw USB
- dockur/macos runs macOS inside QEMU, not a standard Linux container
- usbmuxd bridge would need to reach inside QEMU → macOS VM
- No evidence this works with nested VMs

---

## 3. iPhone USB Behavior (Critical Complexity)

**Source:** StackOverflow, LinuxQuestions, community reports

iPhone USB is NOT a simple device:

| Mode | VID:PID | Behavior |
|------|---------|----------|
| Normal (locked) | 05ac:12a8 | Charging only |
| Normal (unlocked, trusted) | 05ac:12a8 | usbmuxd, PTP, iTunes |
| Recovery Mode | 05ac:1281 | Different PID |
| DFU Mode | 05ac:1227 | Different PID |
| After iOS update prompt | 05ac:12a8 | May disconnect/reconnect |

**Critical issues:**
1. Product ID changes on mode switch — QEMU ARGUMENTS with fixed PID will fail
2. usbmuxd on host claims the device — blocks USB/IP export
3. Multiple USB interfaces — each may load different drivers
4. Host drivers must be unbound before QEMU can claim device (Linux only)
5. `libusb_set_configuration: -6 [BUSY]` — common error when host driver holds device

---

## 4. Xcode in VM (Known Issues)

**Source:** StackOverflow, Apple Community, GitHub issues

### What works:
- VMware Workstation + macOS + iPhone USB passthrough → Xcode sees iPhone (confirmed 2016-2020)
- Proxmox + macOS + PCI-E USB card passthrough → Xcode sees iPhone
- QEMU/KVM on Linux + direct USB passthrough → Xcode sees iPhone (with driver unbinding)

### What doesn't work:
- VirtualBox + macOS + USB → Xcode does NOT see iPhone (multiple reports)
- QEMU + macOS Sonoma + xhci → Xcode does NOT see iPhone (ErichPetersen, 2024)
- Any VM + USB 3.0 → often fails (USB 2.0/EHCI required for iPhone)

### Common requirements:
1. USB 2.0 (EHCI) controller — not USB 3.0 (xHCI)
2. Direct USB passthrough — not network-bridged
3. Host drivers must be unbound (Linux: udev rules + usbfs unbind)
4. iPhone must be plugged directly into port — not via hub
5. "Trust This Computer" must be accepted on iPhone
6. Xcode → Window → Devices → Connect via network checkbox

---

## 5. Verdict by Component

| Component | Status | Confidence | Evidence |
|-----------|--------|------------|----------|
| dockur/macos runs on Windows 11 | VERIFIED | HIGH | README + multiple users |
| Web viewer works in Chrome | VERIFIED | HIGH | README default behavior |
| iPhone USB reaches WSL2 via usbipd | VERIFIED | HIGH | Issue #120 (firmanjml) |
| iPhone USB reaches Docker container | LIKELY | MEDIUM | Issue #120 (partial) |
| QEMU claims iPhone from host driver | UNKNOWN | LOW | No confirmed reports |
| macOS VM sees iPhone | UNKNOWN | LOW | No confirmed reports |
| Xcode sees iPhone in dockur/macos | NOT POSSIBLE | HIGH | No confirmed reports, multiple failure points |
| Xcode builds/installs to iPhone in dockur/macos | NOT POSSIBLE | HIGH | Requires all above to work |

---

## 6. Why This Path Is Not Viable

The chain has too many failure points:

1. **usbipd → WSL2**: Works for iPhone (VERIFIED)
2. **WSL2 → Docker container**: Unclear if `/dev/bus/usb` is accessible (UNVERIFIED)
3. **Docker → QEMU**: QEMU must claim USB from host — iPhone's multi-interface nature causes `BUSY` errors (KNOWN ISSUE)
4. **QEMU → macOS VM**: USB must survive mode switches, PID changes (FRAGILE)
5. **macOS VM → Xcode**: Requires usbmuxd inside VM, Trust pairing, correct USB interface (COMPLEX)
6. **Performance**: Nested virtualization (WSL2 → Docker → QEMU) → macOS will be extremely slow

**Even if USB reaches macOS, Xcode + iPhone in a nested VM is unprecedented in community reports.**

---

## 7. Alternative Approaches

| Approach | Feasibility | Notes |
|----------|-------------|-------|
| Real Mac + Xcode | VERIFIED | Only reliable path |
| Mac cloud (MacStadium, AWS EC2 Mac) | VERIFIED | USB passthrough supported |
| Linux + QEMU + USB passthrough | LIKELY | Needs PCI-E USB card or IOMMU group |
| usbfluxd (network USB) | LIKELY | USB over network, works on Linux |
| dockur/macos + no iPhone | PARTIAL | Can build .app, cannot install on device |
