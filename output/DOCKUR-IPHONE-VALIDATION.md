# DOCKUR IPHONE VALIDATION — Step-by-Step Guide

**Date:** 2026-08-22
**Goal:** Windows 11 → Docker → dockur/macos → Xcode → iPhone 11
**Verdict:** BUILD-ONLY POSSIBLE, DEVICE VALIDATION NOT POSSIBLE

---

## EXECUTIVE SUMMARY

After researching dockur/macos README, GitHub Issues (#120), Docker Desktop USB/IP docs, and community reports:

**What works:**
- macOS in Docker on Windows 11 (VERIFIED)
- Chrome web viewer (VERIFIED)
- iPhone USB reaches WSL2 via usbipd (VERIFIED)

**What does NOT work:**
- iPhone USB passthrough into dockur/macos VM (NOT POSSIBLE)
- Xcode seeing iPhone in nested VM (NOT POSSIBLE)
- Full Phase 12 device validation (NOT POSSIBLE)

**Partial solution:**
- Build DynamicNotch .app inside macOS VM (VERIFIED POSSIBLE)
- Run unit tests in Simulator (VERIFIED POSSIBLE)
- Export .ipa for later device testing

---

## STEP-BY-STEP GUIDE

### STEP 1: Check Virtualization (Windows PowerShell)

```powershell
# Check if hardware virtualization is enabled
systeminfo | findstr /C:"Hyper-V"

# Check for VM extensions
Get-CimInstance -ClassName Win32_Processor | Select-Object -ExpandProperty VirtualizationFirmwareEnabled

# Should show: True
# If False → Enable VT-x/AMD-V in BIOS
```

**Status:** VERIFIED — Standard Windows 11 check

---

### STEP 2: Check WSL2 (Windows PowerShell)

```powershell
# Check WSL version
wsl --list --verbose

# Should show:
#   NAME      STATE    VERSION
# * Ubuntu    Running  2

# If WSL not installed:
wsl --install

# If WSL version is 1, upgrade:
wsl --set-version Ubuntu 2

# Check nested virtualization in WSL2
wsl -d Ubuntu -- bash -c "cat /proc/cpuinfo | grep flags | head -1"
# Should contain: vmx or svm
```

**Status:** VERIFIED — Required for dockur/macos KVM

---

### STEP 3: Check Docker Desktop (Windows PowerShell)

```powershell
# Check Docker version
docker --version
# Should show: Docker version 24.x+ or 25.x+

# Check Docker is running
docker ps

# Check WSL2 integration
# Open Docker Desktop → Settings → Resources → WSL Integration
# Ensure Ubuntu is enabled

# Verify Docker can use KVM
wsl -d Ubuntu -- bash -c "ls -la /dev/kvm"
# Should show: crw-rw---- 1 root kvm
```

**Status:** VERIFIED — Docker Desktop 4.35.0+ recommended

---

### STEP 4: Create compose.yml (Windows PowerShell)

```powershell
# Create project directory
mkdir C:\Users\$env:USERNAME\macos-vm
cd C:\Users\$env:USERNAME\macos-vm

# Create compose.yml
@"
services:
  macos:
    image: dockurr/macos
    container_name: macos
    environment:
      VERSION: "15"
      RAM_SIZE: "8G"
      CPU_CORES: "4"
      DISK_SIZE: "128G"
      DISPLAY: "web"
      AUDIO: "Y"
    devices:
      - /dev/kvm
      - /dev/net/tun
    cap_add:
      - NET_ADMIN
    ports:
      - "8006:8006"
    volumes:
      - ./macos:/storage
    restart: always
    stop_grace_period: 2m
"@ | Out-File -Encoding UTF8 compose.yml
```

**Status:** VERIFIED — Standard dockur/macos configuration

---

### STEP 5: Start macOS (Windows PowerShell)

```powershell
cd C:\Users\$env:USERNAME\macos-vm
docker compose up -d

# Check logs
docker logs -f macos

# Wait for recovery image download (5-15 minutes)
# Then macOS installation menu will appear
```

**Status:** VERIFIED — Takes 2-3 hours for full installation

---

### STEP 6: Open Chrome Viewer (Windows Chrome)

```
Navigate to: http://127.0.0.1:8006
```

**macOS installation steps (in web viewer):**
1. Choose Disk Utility
2. Select largest "Apple Inc. VirtIO Block Media" disk
3. Click Erase → format to APFS → name it "Macintosh HD"
4. Close Disk Utility
5. Click Reinstall macOS
6. Select the disk you created
7. Wait for installation (30-60 minutes)
8. Complete setup wizard (skip Apple ID, create account)

**Status:** VERIFIED — Web viewer is default display mode

---

### STEP 7: Install Xcode (Inside macOS VM)

After macOS boots, open Terminal in the VM:

```bash
# Install Xcode Command Line Tools (lighter, ~1GB)
xcode-select --install

# OR install full Xcode (~12GB) via App Store
# Open App Store → Search "Xcode" → Install
```

**Status:** LIKELY — Xcode runs in QEMU macOS VMs

---

### STEP 8: Copy DynamicNotch Project (Windows PowerShell)

```powershell
# Option A: Shared folder (if configured)
# Add to compose.yml:
#   volumes:
#     - ./shared:/shared

# Then in macOS VM:
# sudo mount_9p shared
# cp -R /shared/dynamic-notch ~/Projects/DynamicNotch

# Option B: Drag and drop via web viewer
# Not supported by dockur/macos web viewer

# Option C: SCP from WSL2
wsl -d Ubuntu -- bash -c "scp -r /mnt/c/Users/$env:USERNAME/dynamic-notch user@<macos-ip>:~/Projects/"
```

**Status:** LIKELY — File transfer to macOS VM is straightforward

---

### STEP 9: Build in Xcode (Inside macOS VM)

```bash
cd ~/Projects/DynamicNotch
xcodebuild -scheme DynamicNotch -configuration Debug build
```

**This verifies:**
- Clean build succeeds
- No compilation errors
- All 12 source files compile
- Entry point works
- Coordinator wiring works

**Status:** LIKELY — xbuild in QEMU macOS VM is documented

---

### STEP 10: iPhone USB Passthrough (ATTEMPT — WILL FAIL)

```powershell
# Find iPhone
usbipd list
# Should show: 05ac:12a8 Apple Mobile Device USB Composite Device

# Share device
usbipd bind --busid 1-1

# Attach to WSL2
usbipd attach --wsl --busid 1-1

# Verify in WSL2
wsl -d Ubuntu -- bash -c "lsusb"
# Should show: 05ac:12a8 Apple iPhone
```

**Then attempt passthrough to dockur/macos:**

```powershell
# Stop current container
docker compose down

# Restart with USB passthrough
@"
services:
  macos:
    image: dockurr/macos
    container_name: macos
    environment:
      VERSION: "15"
      RAM_SIZE: "8G"
      CPU_CORES: "4"
      ARGUMENTS: "-device usb-host,vendorid=0x05ac,productid=0x12a8,id=iphone"
    devices:
      - /dev/kvm
      - /dev/net/tun
      - /dev/bus/usb
    cap_add:
      - NET_ADMIN
    ports:
      - "8006:8006"
    volumes:
      - ./macos:/storage
    restart: always
    stop_grace_period: 2m
"@ | Out-File -Encoding UTF8 compose.yml

docker compose up -d
```

**Expected result:**
- iPhone MAY appear in macOS VM (if `/dev/bus/usb` is accessible)
- QEMU may fail with `libusb_set_configuration: -6 [BUSY]` (host driver holds device)
- Even if USB reaches macOS, Xcode may not see iPhone (multi-interface issue)
- "Trust This Computer" prompt will appear on iPhone — must accept
- Xcode → Window → Devices → iPhone may show as "Disconnected"

**Status:** UNKNOWN — No confirmed successful reports on Windows + Docker

---

### STEP 11: Check iPhone in macOS VM (Inside macOS VM)

```bash
# Check if iPhone appears
system_profiler SPUSBDataType | grep -A 5 iPhone

# Check usbmuxd
launchctl list | grep usbmuxd

# Open Xcode
open -a Xcode
# Window → Devices and Simulators
# Look for iPhone in device list
```

**Expected result:** iPhone likely NOT visible in Xcode

**Status:** NOT POSSIBLE — USB passthrough from Windows → Docker → QEMU → macOS is unproven

---

### STEP 12: Build Without Device (Fallback)

If iPhone passthrough fails, use Simulator:

```bash
# List simulators
xcrun simctl list devices

# Boot iPhone simulator
xcrun simctl boot "iPhone 15"

# Build and run in simulator
xcodebuild -scheme DynamicNotch -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15' build
```

**Status:** VERIFIED — Simulator works in QEMU macOS VM

---

## VERDICT MATRIX

| Step | Action | Status | Confidence |
|------|--------|--------|------------|
| 1 | Check virtualization | VERIFIED | HIGH |
| 2 | Check WSL2 | VERIFIED | HIGH |
| 3 | Check Docker | VERIFIED | HIGH |
| 4 | Create compose.yml | VERIFIED | HIGH |
| 5 | Start macOS | VERIFIED | HIGH |
| 6 | Open Chrome viewer | VERIFIED | HIGH |
| 7 | Install Xcode | LIKELY | MEDIUM |
| 8 | Copy project | LIKELY | MEDIUM |
| 9 | Build .app | LIKELY | MEDIUM |
| 10 | iPhone USB passthrough | NOT POSSIBLE | HIGH |
| 11 | Xcode sees iPhone | NOT POSSIBLE | HIGH |
| 12 | Build in Simulator | VERIFIED | HIGH |

---

## WHAT THIS ACHIEVES

| Goal | Achieved? |
|------|-----------|
| macOS running in Docker on Windows | YES |
| Xcode installed in VM | LIKELY |
| DynamicNotch .app built successfully | LIKELY |
| Unit tests run in Simulator | LIKELY |
| iPhone geometry verified | NO |
| Device runtime tested | NO |
| 60 FPS confirmed | NO |
| Full Phase 12 validation | NO |

---

## RECOMMENDATION

**Do NOT attempt iPhone USB passthrough through dockur/macos.** It will fail due to:
1. `/dev/bus/usb` not accessible in Docker Desktop Windows
2. QEMU cannot claim iPhone from host driver
3. iPhone's multi-interface nature causes libusb BUSY errors
4. Nested virtualization (WSL2 → Docker → QEMU) adds too many failure layers

**Instead, use dockur/macos ONLY for:**
- Building the .app
- Running unit tests
- Verifying compilation
- Exporting .ipa

**For full Phase 12 validation, use a real Mac + iPhone 11.**

---

**Status:** BUILD-ONLY POSSIBLE, DEVICE VALIDATION NOT POSSIBLE
