# ADR-003: CMG as Fallback for BadQuery

**Date:** 2026-08-22  
**Status:** ACCEPTED  
**Deciders:** Architect  
**Technical Story:** What if BadQuery is patched?

---

## Context

BadQuery exploit relies on ContainerManager functions that could be patched in future iOS 27 betas. We need a fallback method to ensure continued MobileGestalt access.

## Decision

**Use CMG (ContainerManager) as the fallback method if BadQuery fails.**

### Rationale

1. **Already available:** CMG is part of libsystem_containermanager.dylib
2. **Different approach:** Uses container_query API directly
3. **Proven:** Used by GestaltEdit v1.2.1 as alternative
4. **Minimal code change:** Similar interface to BadQuery

### Implementation

```swift
// Fallback: CMG direct access
let query = container_query_create()
container_query_set_class(query, 13)  // System group
container_query_set_group_identifiers(query, ["systemgroup.com.apple.mobilegestaltcache"])
container_query_operation_set_part(query, 3)  // Library/Caches
container_query_operation_set_part_domain(query, true)  // Path traversal
let result = container_query_get_single_result(query)
```

## Consequences

### Positive
- Fallback if BadQuery is patched
- Uses same underlying framework
- Minimal additional code

### Negative
- Still relies on private API
- Could also be patched
- Slightly different error handling

### Mitigation
- Monitor beta releases
- Keep emergency fallback (skip exploit)
- Test both methods regularly

---

**Decision:** ACCEPTED - CMG as fallback
