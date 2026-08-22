# ADR-002: Use BadQuery for Primary MobileGestalt Access

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** How to access MobileGestalt on iOS 27?

---

## Context

We need to access MobileGestalt to read device configuration for Dynamic Notch. On iOS 27, the standard MobileGestalt.framework APIs may be restricted. We need a reliable method that works across all beta versions.

## Decision

**Use BadQuery exploit as the primary method for MobileGestalt access.**

### Rationale

1. **Proven to work:** BadQuery works on iOS 27 Beta 1-6 (24A5355q through 24A5418b)
2. **Battle-tested:** Used by mond v2.2 and GestaltEdit v1.2.1
3. **Performance:** Direct binary access is faster than framework calls
4. **Reliability:** ContainerManager functions are stable across betas

### Implementation

```swift
// Primary: BadQuery via C bridge
let token = get_sandbox_token("systemgroup.com.apple.mobilegestaltcache", ...)
let handle = sandbox_extension_consume(token)
// Access MobileGestalt via path traversal
```

## Consequences

### Positive
- Reliable access to MobileGestalt
- Fast binary-level access
- Works on all iOS 27 betas

### Negative
- Relies on private ContainerManager API
- Could be patched in future betas
- Requires C bridge code

### Mitigation
- Maintain CMG fallback (ADR-003)
- Monitor beta releases for patches
- Keep exploit code isolated

---

**Decision:** ACCEPTED - BadQuery as primary method
