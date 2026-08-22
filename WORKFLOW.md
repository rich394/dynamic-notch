# Workflow - Phase Execution

## Main Workflow

```
PHASE-00: DISCOVERY
  Agent: Discovery
  Output: research/inventory.md
  Gate: All files cataloged

PHASE-01: RESEARCH
  Agent: Research
  Output: research/findings/
  Gate: ≥80% confidence

PHASE-02: REVERSE ENGINEERING
  Agent: RE Engineer
  Output: research/reverse-engineering/
  Gate: 3+ APIs mapped

PHASE-03: iOS27 ANALYSIS
  Agent: iOS27 Analyst
  Output: research/compatibility-matrix.md
  Gate: All devices documented

PHASE-04: ARCHITECTURE
  Agent: Architect
  Output: docs/ARCHITECTURE.md + decisions/ADR-*.md
  Gate: 5+ layers, 5+ ADRs

PHASE-05: PROTOTYPE
  Agent: UI Engineer + Integrator
  Output: prototype/ (working code)
  Gate: Notch appears, no crash

PHASE-06: IMPLEMENTATION
  Agent: Implementation
  Output: src/ (full source)
  Gate: Compiles clean

PHASE-07: TESTING
  Agent: Test Engineer
  Output: test/ + test-reports/
  Gate: All tests pass

PHASE-08: HARDENING
  Agent: Performance Engineer
  Output: Optimized code + profiles
  Gate: Performance targets met

PHASE-09: CODE REVIEW
  Agent: Code Reviewer + Security
  Output: code-review-report.md
  Gate: ≥8/10 on all criteria

PHASE-10: RELEASE
  Agent: Release Engineer
  Output: dynamic-notch.zip
  Gate: All quality gates GREEN
```

## File Organization

```
research/
  ├── inventory.md
  ├── findings/
  ├── reverse-engineering/
  └── compatibility-matrix.md

docs/
  ├── ARCHITECTURE.md
  ├── PERFORMANCE.md
  └── ...

decisions/
  ├── ADR-001-*.md
  └── ...

src/
  ├── Core/
  ├── UI/
  ├── Tests/
  └── ...

output/
  ├── release-report.md
  └── dynamic-notch.zip
```

---

**Version:** 1.0
