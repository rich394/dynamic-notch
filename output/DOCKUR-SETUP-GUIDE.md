# dockur/macos Setup Script for DynamicNotch Build Validation

**Run these commands in order from an ADMIN PowerShell window.**

---

## Step 1: Install WSL2

```powershell
# Run as Administrator
wsl --install
# REBOOT required after this
```

After reboot, WSL2 with Ubuntu will auto-install.

---

## Step 2: Install Docker Desktop

```powershell
# Run as Administrator
# Option A: winget (recommended)
winget install Docker.DockerDesktop

# Option B: Manual download
# https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe
# Run installer, enable "Use WSL 2 instead of Hyper-V"
```

After install, restart computer, then launch Docker Desktop.

---

## Step 3: Verify Docker

```powershell
docker --version
docker ps
```

---

## Step 4: Create dockur/macos Project

```powershell
mkdir C:\Users\$env:USERNAME\macos-vm
cd C:\Users\$env:USERNAME\macos-vm
```

Create `compose.yml`:

```yaml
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
```

---

## Step 5: Start macOS

```powershell
cd C:\Users\$env:USERNAME\macos-vm
docker compose up -d
docker logs -f macos
```

Wait for recovery download (5-15 min), then follow installation in browser: http://127.0.0.1:8006

---

## Step 6: Install Xcode (inside macOS VM)

After macOS boots, open Terminal in the VM:

```bash
xcode-select --install
# OR install full Xcode from App Store (~12GB)
```

---

## Step 7: Copy DynamicNotch Project

Add to compose.yml volumes:
```yaml
volumes:
  - ./macos:/storage
  - E:\dynamic-notch:/shared/dynamic-notch
```

In macOS VM terminal:
```bash
sudo mount_9p shared
cp -R /shared/dynamic-notch ~/Projects/DynamicNotch
```

---

## Step 8: Build

```bash
cd ~/Projects/DynamicNotch
xcodebuild -scheme DynamicNotch -configuration Debug build 2>&1 | tee build.log
```

---

## Step 9: Run Tests

```bash
xcodebuild -scheme DynamicNotch -destination 'platform=iOS Simulator,name=iPhone 15' test 2>&1 | tee test.log
```

---

## Step 10: Copy Logs Back

In macOS VM:
```bash
cp build.log test.log /shared/dynamic-notch/output/
```

Logs will appear at `E:\dynamic-notch\output\build.log`
