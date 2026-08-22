# ADR-004: UIWindow Overlay for Dynamic Notch

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** How to render the Dynamic Notch overlay?

---

## Context

We need to render a UI overlay that appears above all other content, similar to Dynamic Island. The overlay must be positioned at the top of the screen, covering the notch area, and support smooth animations.

## Decision

**Use UIWindow with windowLevel set above status bar for the Dynamic Notch overlay.**

### Rationale

1. **Standard approach:** UIWindow is the standard iOS method for system overlays
2. **Proven:** Used by many apps for overlays (e.g., volume HUD, battery indicators)
3. **Full control:** Can position anywhere on screen
4. **Animation support:** Full UIView animation capabilities

### Implementation

```swift
// Create overlay window
let window = UIWindow(windowScene: windowScene)
window.windowLevel = .statusBar + 1  // Above status bar
window.rootViewController = NotchViewController()
window.backgroundColor = .clear
window.isHidden = false

// Position at top center
window.frame = CGRect(
    x: (screenWidth - notchWidth) / 2,
    y: 0,
    width: notchWidth,
    height: notchHeight
)
```

## Consequences

### Positive
- Full control over rendering
- Standard iOS approach
- Supports all animation types
- Works with SwiftUI and UIKit

### Negative
- May conflict with other overlays
- Requires careful z-ordering
- Must handle rotation/orientation

### Mitigation
- Use unique window identifier
- Handle all orientation changes
- Test with other common overlays

---

**Decision:** ACCEPTED - UIWindow overlay approach
