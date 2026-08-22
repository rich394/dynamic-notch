# ADR-006: Public APIs for Event Detection

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** How to detect system events (music, charging, etc.)?

---

## Context

We need to detect various system events to trigger Dynamic Notch content. The events include music playback, charging state, Bluetooth connections, and timers.

## Decision

**Use public APIs for all event detection where possible.**

### Rationale

1. **Stability:** Public APIs are less likely to be deprecated
2. **Documentation:** Well-documented behavior
3. **App Store safe:** No rejection risk
4. **Fallback available:** Can use private APIs if needed

### Event Detection Methods

| Event | Public API | Private Fallback |
|-------|------------|------------------|
| Music | MPNowPlayingInfoCenter | SpringBoard integration |
| Charging | UIDevice.batteryState | IOKit power |
| Bluetooth | CoreBluetooth | IOKit Bluetooth |
| Timer | UNUserNotificationCenter | SpringBoard timer |

### Implementation

```swift
// Music detection (public)
let center = MPNowPlayingInfoCenter.default()
NotificationCenter.default.addObserver(
    forName: .MPNowPlayingInfoCenterDidBecomeActive,
    object: nil,
    queue: .main
) { _ in
    updateMusicState()
}

// Charging detection (public)
UIDevice.current.isBatteryMonitoringEnabled = true
NotificationCenter.default.addObserver(
    forName: UIDevice.batteryStateDidChangeNotification,
    object: nil,
    queue: .main
) { _ in
    updateChargingState()
}
```

## Consequences

### Positive
- App Store safe
- Well-documented
- Stable across iOS versions
- Easy to maintain

### Negative
- May miss some system events
- Limited information from public APIs
- Requires polling for some events

### Mitigation
- Use private APIs as fallback
- Optimize polling frequency
- Accept some feature limitations

---

**Decision:** ACCEPTED - Public APIs preferred
