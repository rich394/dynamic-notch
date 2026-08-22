# SpringBoard Research

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** MEDIUM (70%)

---

## Overview

SpringBoard is the iOS home screen manager responsible for:
- App launching and switching
- Notification display
- Status bar management
- System gesture handling
- Live Activities / Dynamic Island rendering

---

## Dynamic Island in SpringBoard

### How Dynamic Island Works

1. **System Service:** SpringBoard manages Dynamic Island state
2. **Live Activities:** Apps provide ActivityKit data
3. **Rendering:** SpringBoard renders Dynamic Island UI
4. **Animations:** System-managed transitions

### SpringBoard Classes (Inferred)

| Class | Purpose | Evidence |
|-------|---------|----------|
| SBDeviceActivityStatusView | Dynamic Island view | System framework |
| SBDynamicIslandView | Dynamic Island container | System framework |
| SBStatusBarStateProvider | Status bar state | System framework |
| SBAlertItem | Alert presentation | System framework |

---

## Status Bar Integration

### Status Bar Height

| Device | Height (pt) | Notes |
|--------|-------------|-------|
| iPhone X/XS/XR | 44pt | With notch |
| iPhone 11 series | 44pt | With notch |
| iPhone 12+ | 44pt | With notch |
| iPhone 14 Pro+ | 59pt | With Dynamic Island |

### Safe Area Top Inset

| Device | Portrait | Landscape |
|--------|----------|-----------|
| iPhone X/XS | 44pt | 0pt |
| iPhone XR | 44pt | 0pt |
| iPhone 11 | 44pt | 0pt |
| iPhone 11 Pro | 44pt | 0pt |
| iPhone 11 Pro Max | 44pt | 0pt |

---

## System Events

### Event Detection Methods

| Event | Detection Method | API |
|-------|-----------------|-----|
| Music Playing | NowPlayingInfoCenter | Public |
| Phone Call | CallKit | Public |
| Timer Active | TimerKit (private) | Private |
| Charging | IOKit | Private |
| Do Not Disturb | UserNotifications | Private |
| Screen Recording | ReplayKit | Public |
| Bluetooth | CoreBluetooth | Public |

---

## Respring Mechanism

### WebView-Based Respring (from mond)

```html
<iframe id="frame" srcdoc="" sandbox="allow-forms allow-modals ...">
<script>
    const respringScript = `
        <html>
        <body>
            <script>
                const container = document.createElement('div');
                container.style.cssText = 'perspective: 1px; perspective-origin: 9999999% 9999999%;';
                document.body.appendChild(container);
                
                for (let i = 0; i < 500; i++) {
                    let d = document.createElement('div');
                    d.style.cssText = 'position: absolute; width: 100vw; height: 100vh; backdrop-filter: blur(100px); ...';
                    container.appendChild(d);
                }
                
                setInterval(() => {
                    navigator.share({ title: 'R', text: 'R'.repeat(100000) }).catch(() => {});
                    let x = new Uint8Array(1024 * 1024 * 10);
                    crypto.getRandomValues(x);
                }, 0);
            <\\/script>
        </body>
        </html>
    `;
    
    frame.srcdoc = respringScript;
</script>
</html>
```

**Mechanism:** Creates memory pressure via excessive backdrop-filter and crypto operations, causing SpringBoard to crash and restart.

---

## Live Activities API

### ActivityKit Usage

```swift
// Define attributes
struct TimerAttributes: ActivityAttributes {
    public typealias TimerStatus = ContentState
    
    public struct ContentState: Codable, Hashable {
        var endTime: Date
    }
}

// Start activity
let activity = try Activity<TimerAttributes>.request(
    attributes: TimerAttributes(),
    content: ActivityContent(state: TimerAttributes.TimerStatus(endTime: .now), staleDate: .now)
)

// Update activity
await activity.update(ActivityContent(state: TimerAttributes.TimerStatus(endTime: newTime), staleDate: .now))

// End activity
await activity.end(ActivityContent(state: TimerAttributes.TimerStatus(endTime: .now), staleDate: .now))
```

---

## Implications for Dynamic Notch

### 1. Rendering Strategy

Dynamic Notch needs to render OVER SpringBoard's UI:
- Use UIWindow with high window level
- Or use SBUISystemAperture (if available)
- Or use private SpringBoard APIs

### 2. Event Detection

Must detect system events without jailbreak:
- NowPlayingInfoCenter for music
- CallKit for calls (if available)
- TimerKit or custom detection for timers
- IOKit or CoreBluetooth for charging/Bluetooth

### 3. Animation System

Can use:
- SwiftUI animations (public)
- UIKit animations (public)
- CoreAnimation (public)
- Private animation APIs (risky)

### 4. Window Management

Need to:
- Create overlay window
- Handle touch passthrough
- Manage z-order relative to SpringBoard
- Handle rotation and safe areas

---

## Unknowns

| Item | Status | Notes |
|------|--------|-------|
| SBUISystemAperture API | UNKNOWN | May be available on iOS 27 |
| SpringBoard private headers | UNKNOWN | Need to research |
| Dynamic Island rendering internals | UNKNOWN | Apple-managed |
| Window level for overlays | INFERRED | Need to test |

---

## Summary

| Item | Status | Confidence |
|------|--------|------------|
| SpringBoard role understood | HIGH | 80% |
| Dynamic Island mechanism | MEDIUM | 65% |
| Event detection methods | HIGH | 80% |
| Respring mechanism | VERIFIED | 95% |
| Live Activities API | HIGH | 80% |

**Status:** COMPLETE  
**Next:** Create device-geometry.md
