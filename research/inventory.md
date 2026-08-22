# Workspace Inventory

**Scan Date:** 2026-08-22  
**Total Files:** 128  
**Confidence:** HIGH (95%)

---

## Summary by Category

| Category | Count | Total Size | Notes |
|----------|------:|------------|-------|
| **Documentation (.md)** | 44 | ~73 KB | Project docs, prompts, templates, ADRs |
| **Source -- Swift (.swift)** | 28 | ~237 KB | iOS app source (GestaltEdit + mond-2.2) |
| **Source -- Objective-C (.m)** | 3 | ~15 KB | GestaltEdit Obj-C implementations |
| **Source Headers (.h)** | 6 | ~2.3 KB | C/Obj-C/Bridging headers |
| **Source -- C (.c)** | 2 | ~9 KB | bad_query exploit code |
| **IPA Packages (.ipa)** | 2 | 8.8 MB | Pre-built unsigned app packages |
| **Binary Executables** | 2 | 3.3 MB | Mach-O executables inside extracted IPAs |
| **Compiled Asset Catalogs (.car)** | 2 | 8.1 MB | Xcode compiled assets |
| **Xcode Project Config (.pbxproj)** | 2 | 28 KB | Build settings for both source projects |
| **Xcode Workspace Config** | 2 | 270 B | Workspace data files |
| **Swift Package Config (.resolved)** | 1 | 664 B | SPM dependency lockfile |
| **Property Lists (.plist)** | 5 | 4.6 KB | Info.plist and scheme configs |
| **JSON Config** | 4 | 1.4 KB | Asset catalogs and icon definitions |
| **YAML CI/CD Workflows** | 2 | 3 KB | GitHub Actions release pipelines |
| **Localization (.strings)** | 2 | 20 KB | Simplified Chinese translations |
| **Images -- PNG** | 14 | 2.3 MB | App icons, screenshots, assets |
| **Images -- JPEG** | 3 | 42 KB | RewardCode, SUSSAvatar |
| **Images -- SVG** | 2 | 2.8 KB | Vector icon assets |
| **Git Config (.gitignore)** | 1 | 304 B | Root gitignore |
| **License** | 1 | 1,081 B | Open source license |
| **Xcode User Data** | 2 | 1.2 KB | Breakpoints, scheme management |
| **Privacy Manifest (.xcprivacy)** | 1 | 599 B | ZIPFoundation privacy info |
| **Package Info (PkgInfo)** | 2 | 16 B | Bundle identifiers |

---

## IPA Files

| Name | Size | Build | Purpose | Confidence |
|------|------|-------|---------|------------|
| `GestaltEdit-v1.2.1-unsigned.ipa` | 5.6 MB | v1.2.1 unsigned | MobileGestalt manipulation tool | HIGH |
| `mond.ipa` | 3.2 MB | v2.2 unsigned | System customization/exploit tool | HIGH |

---

## Source Code

### GestaltEdit Project (`GestaltEdit-1.2.1/`)

| Path | Type | Purpose | Confidence |
|------|------|---------|------------|
| `GestaltEdit/ContentView.swift` | Swift | Main UI view | HIGH |
| `GestaltEdit/GestaltAccess.h` | Obj-C Header | Gestalt access interface | HIGH |
| `GestaltEdit/GestaltAccess.m` | Obj-C | Gestalt access implementation | HIGH |
| `GestaltEdit/GestaltBackupStore.swift` | Swift | Backup storage | HIGH |
| `GestaltEdit/BadQueryBridge.m` | Obj-C | BadQuery exploit bridge | HIGH |

### mond Project (`mond-2.2/`)

| Path | Type | Purpose | Confidence |
|------|------|---------|------------|
| `mond/mond.swift` | Swift | Main entry point | HIGH |
| `mond/bridging.h` | Header | C-Swift bridging | HIGH |
| `mond/exploit/unsbx.swift` | Swift | Sandbox escape | HIGH |
| `mond/exploit/cmg.swift` | Swift | MobileGestalt exploit | HIGH |
| `mond/exploit/bad_query/bad_query.h` | Header | BadQuery interface | HIGH |
| `mond/exploit/bad_query/bad_query.c` | C | BadQuery implementation | HIGH |
| `mond/helpers/utils.swift` | Swift | Utility functions | HIGH |
| `mond/helpers/sbx.swift` | Swift | Sandbox utilities | HIGH |
| `mond/helpers/mg.swift` | Swift | MobileGestalt helpers | HIGH |
| `mond/helpers/keepalive.swift` | Swift | Process keepalive | HIGH |
| `mond/helpers/posterboard/tendies.swift` | Swift | Tendies helper | HIGH |
| `mond/helpers/posterboard/poster.swift` | Swift | Poster helper | HIGH |
| `mond/views/app/ContentView.swift` | Swift | Main UI | HIGH |
| `mond/views/app/SettingsView.swift` | Swift | Settings UI | HIGH |
| `mond/views/app/LogView.swift` | Swift | Log UI | HIGH |
| `mond/views/tweaks/SantanderView.swift` | Swift | Santander tweak | HIGH |
| `mond/views/tweaks/mobilegestalt/GestaltView.swift` | Swift | Gestalt UI | HIGH |
| `mond/views/tweaks/mobilegestalt/CEView.swift` | Swift | CE UI | HIGH |
| `mond/views/tweaks/posterboard/PosterView.swift` | Swift | Poster UI | HIGH |
| `mond/views/tweaks/posterboard/TendiesView.swift` | Swift | Tendies UI | HIGH |

---

## Binaries

| Name | Arch | Purpose | Confidence |
|------|------|---------|------------|
| `GestaltEdit.app/GestaltEdit` | Mach-O ARM64 | GestaltEdit executable | HIGH |
| `mond.app/mond` | Mach-O ARM64 | mond executable | HIGH |

---

## Documentation

| Path | Purpose | Confidence |
|------|---------|------------|
| `README.md` | Project overview | HIGH |
| `PROJECT_SPEC.md` | Specifications | HIGH |
| `AGENTS.md` | Agent roles | HIGH |
| `WORKFLOW.md` | Phase workflow | HIGH |
| `QUALITY_GATE.md` | Release criteria | HIGH |
| `CHANGELOG.md` | Version history | HIGH |
| `prompts/MASTER.md` | Orchestrator prompt | HIGH |
| `prompts/DISCOVERY.md` | Discovery agent prompt | HIGH |
| `prompts/RESEARCH.md` | Research agent prompt | HIGH |
| `prompts/REVERSE_ENGINEERING.md` | RE agent prompt | HIGH |
| `prompts/IOS27_ANALYST.md` | iOS27 analyst prompt | HIGH |
| `prompts/ARCHITECT.md` | Architect prompt | HIGH |
| `prompts/UI_ENGINEER.md` | UI engineer prompt | HIGH |
| `prompts/SYSTEM_INTEGRATION.md` | System integrator prompt | HIGH |
| `prompts/IMPLEMENTATION.md` | Implementation agent prompt | HIGH |
| `prompts/TEST_ENGINEER.md` | Test engineer prompt | HIGH |
| `prompts/DEBUGGER.md` | Debugger prompt | HIGH |
| `prompts/PERFORMANCE_ENGINEER.md` | Performance engineer prompt | HIGH |
| `prompts/SECURITY_REVIEWER.md` | Security reviewer prompt | HIGH |
| `prompts/CODE_REVIEWER.md` | Code reviewer prompt | HIGH |
| `prompts/RELEASE_ENGINEER.md` | Release engineer prompt | HIGH |
| `phases/PHASE-00-[NAME].md` | Phase 00 template | MEDIUM |
| `templates/*.md` | Document templates | HIGH |
| `decisions/*.md` | ADR templates | HIGH |

---

## Config Files

| Path | Purpose | Confidence |
|------|---------|------------|
| `mond-2.2/mond.xcodeproj/project.pbxproj` | Xcode project config | HIGH |
| `GestaltEdit-1.2.1/GestaltEdit.xcodeproj/project.pbxproj` | Xcode project config | HIGH |
| `mond-2.2/.github/workflows/ios-release.yml` | CI/CD pipeline | HIGH |
| `GestaltEdit-1.2.1/.github/workflows/release-unsigned.yml` | CI/CD pipeline | HIGH |
| `mond-2.2/mond.xcodeproj/project.xcworkspace/.../Package.resolved` | SPM dependencies | HIGH |

---

## By Area

| Area | File Count | Description |
|------|-----------:|-------------|
| **Project Framework** (root) | 50 | Orchestration docs, prompts, templates, decisions, phases, output |
| **GestaltEdit Source** (GestaltEdit-1.2.1/) | 28 | Complete iOS project: 8 Swift, 3 Obj-C, configs, assets |
| **GestaltEdit IPA Extract** (GestaltEdit-v1.2.1-unsigned/) | 10 | Extracted .app bundle with binary, assets, resources |
| **mond IPA Extract** (mond/) | 8 | Extracted .app bundle with binary, assets, ZIPFoundation |
| **mond Source** (mond-2.2/) | 32 | Complete iOS project: 18 Swift, 2 C, configs, assets, CI/CD |

---

## Notable Observations

1. **Placeholder documentation**: All 14 files in `docs/` are stubs (~170 bytes each), awaiting population by AI agents.
2. **Two reference apps for RE**: Both GestaltEdit and mond contain MobileGestalt/BadQuery exploit code - primary reverse engineering targets.
3. **Empty research directory**: `research/findings/` and `research/reverse-engineering/` exist but contain no files yet.
4. **No build artifacts**: `output/` contains only a readme - no compiled Dynamic Notch builds exist yet.
5. **Language mix**: Swift (primary), Objective-C (bridge to private APIs), C (low-level exploit code).
6. **Largest files**: GestaltEdit-v1.2.1-unsigned.ipa (5.6 MB), mond.ipa (3.2 MB), Assets.car files (2.6-5.5 MB).

---

**Status:** COMPLETE  
**Next:** Create dependency-map.md and unknowns.md
