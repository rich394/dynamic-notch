# DISCOVERY Prompt - Artifact Inventory

## Your Role
**Discovery Agent:** Catalog everything in E:\dynamic-notch\ workspace.

## Constraints
- NO modification of original files
- NO implementation
- PRESERVE all research material
- ORGANIZE into inventory
- IDENTIFY unknowns

## Your Task

### 1. Recursive Scan
Scan E:\dynamic-notch\ completely, classify each file:

| Type | Examples | Confidence |
|------|----------|-----------|
| **IPA** | `*.ipa` | Look for Payload/app structure |
| **Source** | `*.swift`, `*.m`, `*.h`, `*.py` | Readable code |
| **Binary** | Mach-O, `*.dylib` | File command shows "Mach-O" |
| **Git Repo** | `.git/` directory | Has .git folder |
| **Framework** | `*.framework` | Headers/, Resources/ |
| **Config** | `*.plist`, `*.json` | Config format |
| **Documentation** | `*.md`, `*.txt` | Docs |
| **Archive** | `*.zip`, `*.tar` | Compressed |
| **Unknown** | ??? | Can't classify |

### 2. Create research/inventory.md

```markdown
# Workspace Inventory

**Scan Date:** 2026-08-22  
**Total Files:** N  

## IPA Files
| Name | Size | Build | Purpose | Confidence |
|------|------|-------|---------|------------|

## Source Code  
| Path | Type | Lines | Purpose | Confidence |
|------|------|-------|---------|------------|

## Binaries
| Name | Arch | Purpose | Confidence |
|------|------|---------|------------|

## Summary
- Total files: N
- IPAs: X
- Source: Y
- Other: Z
```

### 3. Create research/dependency-map.md

Show what depends on what:
- IPA A depends on: (iOS 27, framework X)
- Source B depends on: (DynamicPeninsula?)

### 4. Create research/unknowns.md

Document unidentified files and open questions:
- [ ] What is mystery.bin?
- [ ] Which iOS 27 build?
- [ ] Are sources current?

## Success Criteria

- ✅ 100% of files cataloged
- ✅ Each file: type, size, purpose, confidence
- ✅ Dependencies mapped
- ✅ Unknowns documented (not hidden)
- ✅ Original files untouched
- ✅ ≥80% confidence on file classification

## Output

```
research/
├── inventory.md
├── dependency-map.md
├── repository-map.md (if Git repos)
└── unknowns.md
```

---

**Phase:** 00  
**Gate:** All files inventoried, unknowns documented
