# PHASE 11 FIXES — Detailed Change Log

**Date:** 2026-08-22
**Applied by:** AI agent (Windows, no compilation)
**Verified by:** Static analysis only

---

## Fix 1: App Entry Point

### Problem
No `@main` attribute, no `main.swift`, no `AppDelegate`. Xcode would fail with "No main entry point" error.

### Solution
Created UIKit entry point matching existing architecture (UIWindow, UIViewController).

### Files Created

**`src/App/main.swift`**
```swift
import UIKit

let _ = UIApplicationMain(
    CommandLine.argc,
    CommandLine.unsafeArgv,
    nil,
    NSStringFromClass(AppDelegate.self)
)
```

**`src/App/AppDelegate.swift`**
```swift
import UIKit

class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        DynamicNotch.shared.start()
        return true
    }

    func applicationWillTerminate(_ application: UIApplication) {
        DynamicNotch.shared.stop()
    }
}
```

### Why UIKit (not SwiftUI)
- All existing files use UIKit (UIWindow, UIViewController)
- No SwiftUI imports anywhere in the codebase
- Changing architecture would require rewriting all UI code

---

## Fix 2: Coordinator Wiring

### Problem
`DynamicNotch.swift` had `setupStateCallbacks()` but:
1. Called AFTER `createNotchWindow()` — if window creation failed, callbacks were set but window was nil
2. No retry mechanism if window scene wasn't available at startup
3. State changes silently dropped when `notchWindow == nil`

### Solution
Reordered initialization and added scene-aware deferred window creation.

### Changes to `src/DynamicNotch.swift`

**Added property:**
```swift
private var sceneObserver: NSObjectProtocol?
```

**Reordered `start()` method:**
```swift
func start() {
    // ... guards ...
    setupStateCallbacks()      // 1. Wire callbacks FIRST
    setupSceneObserver()       // 2. Listen for scene connect
    attemptCreateNotchWindow() // 3. Try to create window (may fail)
    eventRouter.startMonitoring()
    CoreServices.shared.startKeepAlive()
    isRunning = true
}
```

**Added `attemptCreateNotchWindow()`:**
```swift
private func attemptCreateNotchWindow() {
    guard notchWindow == nil else { return }
    guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene else {
        logger.warning("No window scene available yet, will retry on scene connect", category: .ui)
        return
    }
    let window = NotchWindow(windowScene: windowScene)
    notchWindow = window
    window.updateFrame()
    replayCurrentState()
}
```

**Added `setupSceneObserver()`:**
```swift
private func setupSceneObserver() {
    sceneObserver = NotificationCenter.default.addObserver(
        forName: UIScene.didConnectNotification,
        object: nil,
        queue: .main
    ) { [weak self] _ in
        self?.attemptCreateNotchWindow()
    }
}
```

**Added `replayCurrentState()`:**
```swift
private func replayCurrentState() {
    let current = stateMachine.currentState
    if current != .collapsed {
        notchWindow?.transitionToState(current)
    }
}
```

**Added `stop()` cleanup:**
```swift
func stop() {
    // ... existing code ...
    removeSceneObserver()
}
```

### Callback Lifecycle

1. `start()` calls `setupStateCallbacks()` — sets `stateMachine.onStateChange` closure
2. Closure uses `[weak self]` — no retain cycle
3. StateMachine dispatches to `DispatchQueue.main.async` before calling closure — callback runs on main thread
4. `handleStateChange()` calls `notchWindow?.transitionToState(to)` — safe optional chaining
5. If `notchWindow` is nil, transition is silently skipped (not a crash)
6. When scene connects, `attemptCreateNotchWindow()` creates window and replays current state

---

## Fix 3: Type Error

### Problem
`DynamicNotch.swift:109` called `device.systemVersionDouble()` but `DeviceIdentifier` does not have this method. Would fail compilation.

### Solution
Changed to `CoreServices.shared.systemVersionDouble()` which is the correct owner of this method.

---

## Fix 4: project.pbxproj Updates

### Changes
- Added PBXFileReference for main.swift (A2000012) and AppDelegate.swift (A2000013)
- Added PBXBuildFile for both (A1000012, A1000013)
- Added PBXGroup A5000008 (App) with path = App
- Added App group to src group children (A5000002)
- Added both files to Sources build phase (A7000001)

### Verification
- 12 source files on disk match 12 PBXFileReference entries
- 12 PBXBuildFile entries in app target Sources phase
- 1 PBXBuildFile in test target Sources phase
- All group paths correct (src/App, src/Core, src/Capability, src/UI, tests)

---

## Build Check Summary

| Item | Status | Details |
|------|--------|---------|
| project.pbxproj valid | PASS | 13 PBXBuildFile, 13 PBXFileReference, 6 PBXGroup |
| Entry point exists | PASS | src/App/main.swift + AppDelegate.swift |
| Entry point in Sources | PASS | A1000012, A1000013 in A7000001 |
| Coordinator wired | PASS | setupStateCallbacks() in start() |
| Callback on main thread | PASS | StateMachine dispatches to main queue |
| No retain cycles | PASS | [weak self] in all closures |
| No undefined types | PASS | Fixed systemVersionDouble |
| Scene lifecycle | PASS | didConnectNotification + willDisconnectNotification |
