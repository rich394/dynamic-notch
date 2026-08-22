# ADR-007: Background Audio for Keep Alive

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** How to keep Dynamic Notch running in background?

---

## Context

Dynamic Notch needs to monitor system events even when the app is not in the foreground. iOS restricts background execution to preserve battery life.

## Decision

**Use background audio playback as the keep-alive mechanism.**

### Rationale

1. **Proven method:** Used by many apps (e.g., music players, podcasts)
2. **Reliable:** Apple allows continuous background audio
3. **Low impact:** Minimal battery drain with silent audio
4. **Controls available:** System media controls available

### Implementation

```swift
// Setup background audio
let audioSession = AVAudioSession.sharedInstance()
try audioSession.setCategory(.playback, mode: .default)
try audioSession.setActive(true)

// Play silent audio
let silentURL = Bundle.main.url(forResource: "silent", withExtension: "mp3")!
let player = try AVAudioPlayer(contentsOf: silentURL)
player.numberOfLoops = -1  // Loop forever
player.volume = 0.01       // Nearly silent
player.play()
```

## Consequences

### Positive
- Reliable background execution
- System media controls available
- Minimal battery impact
- Well-documented approach

### Negative
- Shows in Control Center
- May confuse users
- Requires audio file in bundle
- System may kill if idle too long

### Mitigation
- Use minimal audio file
- Show explanation in settings
- Implement state persistence
- Handle background termination

---

**Decision:** ACCEPTED - Background audio for keep alive
