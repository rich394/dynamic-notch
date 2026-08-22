# ADR-005: SwiftUI for Notch UI Views

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** Which UI framework for notch content?

---

## Context

We need to build the Dynamic Notch UI views that display content when expanded. The views must support smooth animations, dynamic content, and be maintainable.

## Decision

**Use SwiftUI for all Dynamic Notch UI views.**

### Rationale

1. **Modern approach:** SwiftUI is Apple's recommended UI framework
2. **Declarative:** Easier to maintain and modify
3. **Animation support:** Built-in animation capabilities
4. **Live Preview:** Faster development iteration
5. **iOS 27 optimized:** Better performance on latest OS

### Implementation

```swift
// SwiftUI notch view
struct NotchView: View {
    @State private var isExpanded = false
    
    var body: some View {
        VStack {
            if isExpanded {
                ExpandedContent()
            } else {
                CollapsedIndicator()
            }
        }
        .animation(.spring(), value: isExpanded)
    }
}
```

## Consequences

### Positive
- Modern, maintainable code
- Built-in animation support
- Better iOS 27 performance
- Easier to add new features

### Negative
- Requires UIKit bridge for UIWindow
- Some advanced animations need UIKit
- Learning curve for UIKit developers

### Mitigation
- Use UIViewRepresentable for UIWindow
- Keep UIKit for complex animations
- Provide UIKit fallback if needed

---

**Decision:** ACCEPTED - SwiftUI for UI views
