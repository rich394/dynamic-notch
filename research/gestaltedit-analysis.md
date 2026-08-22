# GestaltEdit v1.2.1 Analysis

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** HIGH (90%)

---

## Overview

GestaltEdit is a MobileGestalt utility that runs directly on iPhone and iPad. It provides capability presets, a complete field editor, and backup/import/restore workflows.

**Version:** 1.2.1  
**Author:** frs0n (SUSS)  
**License:** MIT  
**Bundle ID:** me.ssus.gestaltedit

---

## Architecture

```
GestaltEdit
├── App Entry
│   └── ContentView.swift (Main UI)
├── Core
│   ├── GestaltAccess.h/.m (Objective-C, MobileGestalt access)
│   ├── BadQueryBridge.h/.m (Objective-C, BadQuery integration)
│   └── GestaltBackupStore.swift (Backup management)
└── Views
    ├── TweakWorkbench (Preset toggles)
    ├── AdvancedGestaltEditor (Field editor)
    └── BackupLibrary (Backup management)
```

---

## Key Components

### 1. GestaltAccess (Objective-C)

**Purpose:** High-level MobileGestalt access service

**Key Methods:**
- `+isRunningSupportedOS` - Check iOS 27 beta 1-4
- `+currentOSBuild` - Get Darwin build identifier
- `-connectWithError:` - Acquire BadQuery lease
- `-readGestaltWithError:` - Read and parse plist
- `-readGestaltDataWithError:` - Read raw plist data
- `-saveGestalt:error:` - Write plist with verification

**Evidence:** GestaltAccess.h:14-37, GestaltAccess.m:62-268

### 2. BadQueryBridge (Objective-C)

**Purpose:** Independent BadQuery implementation

**Key Components:**
- `BadQueryAPI` struct - Function pointers
- `BadQuerySharedAPI()` - Load and cache API
- `BadQueryBridgeAvailable()` - Check API availability
- `BadQueryLease` class - Sandbox extension manager

**Evidence:** BadQueryBridge.m:47-167

### 3. GestaltBackupStore (Swift)

**Purpose:** Backup management

**Key Functions:**
- `create(from:)` - Create backup from data
- `list()` - List all backups
- `data(for:)` - Read backup data
- `delete(_:)` - Delete backup

**Evidence:** GestaltBackupStore.swift:12-65

### 4. ContentView (SwiftUI)

**Purpose:** Main user interface

**Tabs:**
1. **Tools** - Preset toggles (Dynamic Island, AOD, etc.)
2. **Fields** - Advanced plist editor
3. **Restore** - Backup management

**Evidence:** ContentView.swift:5-39

---

## Supported iOS Builds

```objc
+ (BOOL)isRunningSupportedOS
{
    NSOperatingSystemVersion version = NSProcessInfo.processInfo.operatingSystemVersion;
    NSString *build = self.currentOSBuild;

    return version.majorVersion == 27 && (
        [build isEqualToString:@"24A5355q"] || // iOS / iPadOS 27 beta 1
        [build isEqualToString:@"24A5370h"] || // iOS / iPadOS 27 beta 2
        [build isEqualToString:@"24A5380h"] || // iOS / iPadOS 27 beta 3
        [build isEqualToString:@"24A5380i"] || // iPadOS 27 beta 3 v2
        [build isEqualToString:@"24A5380l"] || // iOS / iPadOS 27 Public Beta 1
        [build isEqualToString:@"24A5390f"]    // iOS / iPadOS 27 beta 4
    );
}
```

**Evidence:** GestaltAccess.m:90-103

---

## BadQuery Integration

### Lease Acquisition

```objc
- (BOOL)connectWithError:(NSError **)error
{
    NSString *badQueryTarget = [kBadQueryMobileGestaltCacheDirectory
        stringByAppendingPathComponent:kGestaltPlistFileName];
    NSString *badQueryPlist = [kMobileGestaltCacheDirectory
        stringByAppendingPathComponent:kGestaltPlistFileName];
    
    BadQueryLease *badQueryLease = [BadQueryLease leaseForPath:badQueryTarget
                                                        error:&badQueryDetail];
    if (!badQueryLease) { /* handle error */ }
    if (!GestaltCanOpenReadWrite(badQueryPlist)) { /* handle error */ }
    
    _activeBadQueryLease = badQueryLease;
    self.isConnected = YES;
    self.plistPath = badQueryPlist;
    return YES;
}
```

**Evidence:** GestaltAccess.m:107-156

### File Write with Verification

```objc
- (BOOL)saveGestalt:(NSDictionary *)plist error:(NSError **)error
{
    int fd = open(targetPath.fileSystemRepresentation,
                  O_WRONLY | O_CLOEXEC | O_NOFOLLOW);
    
    BOOL wrote = ftruncate(fd, 0) == 0 &&
        lseek(fd, 0, SEEK_SET) == 0 &&
        GestaltWriteAll(fd, data) &&
        fsync(fd) == 0;
    
    if (!wrote) {
        // Rollback to original
        ftruncate(fd, 0);
        lseek(fd, 0, SEEK_SET);
        GestaltWriteAll(fd, original);
        fsync(fd);
        close(fd);
        return NO;
    }
    close(fd);
    
    // Verify write
    NSData *verification = [NSData dataWithContentsOfFile:targetPath];
    if (![verification isEqualToData:data]) {
        return NO;
    }
    return YES;
}
```

**Evidence:** GestaltAccess.m:201-268

---

## Dynamic Island Subtypes

From GestaltEdit source (DynamicIslandOption):

| Subtype | Device | Title |
|---------|--------|-------|
| 2556 | iPhone 14 Pro | 14 Pro |
| 2796 | iPhone 14 Pro Max | 14 Pro Max |
| 2976 | iPhone 15 Pro Max | 15 Pro Max |
| 2622 | iPhone 16 Pro | 16 Pro |
| 2868 | iPhone 16 Pro Max | 16 Pro Max |
| 2736 | iPhone Air | Air |

---

## Tweak Catalog

GestaltEdit provides presets for:

1. **Dynamic Island** - Device subtypes and support flag
2. **Always-On Display** - AOD and vibrancy
3. **Boot/Shutdown Chime**
4. **Charge Limit Menu**
5. **Tap to Wake**
6. **Camera Control** (iPhone 16)
7. **Apple Pencil Settings**
8. **Action Button Settings**
9. **Collision SOS**
10. **Wallpaper Parallax**
11. **Liquid Glass Low-Performance Mode**
12. **Pulse Width Modulation**
13. **Security Research Device Mode**
14. **Allow iPad Apps**
15. **Stage Manager Support**
16. **Apple Internal Install**
17. **Internal Storage View**
18. **Region Restrictions**
19. **Apple Intelligence** (with region spoofing)
20. **iPadOS Mode** (CacheData patch)

---

## Key Differences from Mond

| Feature | GestaltEdit | Mond |
|---------|-------------|------|
| Language | Swift + Objective-C | Swift + C |
| UI Framework | SwiftUI | SwiftUI + PartyUI |
| Backup System | Full backup library | Simple backup |
| Field Editor | Complete editor | CEView only |
| Exploit | BadQuery only | BadQuery + CMG |
| License | MIT | AGPL-3.0 |

---

## Build Configuration

```bash
xcodebuild \
  -project GestaltEdit.xcodeproj \
  -scheme GestaltEdit \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  DEVELOPMENT_TEAM=YOUR_TEAM_ID \
  build
```

---

## Summary

| Component | Status | Confidence |
|-----------|--------|------------|
| Architecture understood | VERIFIED | 95% |
| BadQuery integration documented | VERIFIED | 95% |
| File write system analyzed | VERIFIED | 90% |
| Tweak catalog complete | VERIFIED | 95% |
| Build configuration documented | HIGH | 85% |

**Status:** COMPLETE  
**Next:** Create dynamicpeninsula-analysis.md
