import UIKit

/// Main coordinator for Dynamic Notch
final class DynamicNotch {

    static let shared = DynamicNotch()

    private let logger = DynamicNotchLogger.shared
    private let device = DeviceIdentifier.shared
    private let eventRouter = EventRouter.shared
    private let stateMachine = NotchStateMachine.shared

    private var notchWindow: NotchWindow?
    private var isRunning = false
    private var sceneObserver: NSObjectProtocol?

    private init() {}

    func start() {
        guard !isRunning else {
            logger.warning("DynamicNotch already running", category: .general)
            return
        }

        logger.info("Starting DynamicNotch", category: .general)

        guard device.isDeviceSupported() else {
            logger.error("Device not supported: \(device.deviceModel().displayName)", category: .general)
            return
        }

        guard device.isIOSSupported() else {
            logger.error("iOS version not supported", category: .general)
            return
        }

        setupStateCallbacks()
        setupSceneObserver()
        attemptCreateNotchWindow()
        eventRouter.startMonitoring()
        CoreServices.shared.startKeepAlive()

        isRunning = true
        logger.info("DynamicNotch started successfully", category: .general)
    }

    func stop() {
        guard isRunning else { return }

        logger.info("Stopping DynamicNotch", category: .general)

        eventRouter.stopMonitoring()
        CoreServices.shared.stopKeepAlive()
        removeNotchWindow()
        removeSceneObserver()

        isRunning = false
        logger.info("DynamicNotch stopped", category: .general)
    }

    // MARK: - Window Management

    private func attemptCreateNotchWindow() {
        guard notchWindow == nil else { return }

        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene else {
            logger.warning("No window scene available yet, will retry on scene connect", category: .ui)
            return
        }

        let window = NotchWindow(windowScene: windowScene)
        notchWindow = window
        window.updateFrame()
        logger.info("Notch window created", category: .ui)

        replayCurrentState()
    }

    private func removeNotchWindow() {
        notchWindow?.isHidden = true
        notchWindow = nil
    }

    // MARK: - Scene Lifecycle

    private func setupSceneObserver() {
        sceneObserver = NotificationCenter.default.addObserver(
            forName: UIScene.didConnectNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.attemptCreateNotchWindow()
        }
    }

    private func removeSceneObserver() {
        if let observer = sceneObserver {
            NotificationCenter.default.removeObserver(observer)
            sceneObserver = nil
        }
    }

    // MARK: - State Callbacks

    private func setupStateCallbacks() {
        stateMachine.onStateChange = { [weak self] previous, current in
            self?.handleStateChange(from: previous, to: current)
        }

        stateMachine.onEventDetected = { [weak self] event in
            self?.handleEvent(event)
        }
    }

    private func handleStateChange(from: NotchStateMachine.NotchState, to: NotchStateMachine.NotchState) {
        logger.info("State change: \(from.rawValue) -> \(to.rawValue)", category: .state)
        notchWindow?.transitionToState(to)
    }

    private func handleEvent(_ event: NotchStateMachine.EventType) {
        switch event {
        case .musicActive(let title, let artist):
            notchWindow?.notchViewController?.updateMusicContent(title: title, artist: artist)

        case .chargingStarted:
            break

        case .bluetoothConnected(let name):
            break

        default:
            break
        }
    }

    /// Replays current state to window if window was created after state already changed
    private func replayCurrentState() {
        let current = stateMachine.currentState
        if current != .collapsed {
            logger.info("Replaying state \(current.rawValue) to newly created window", category: .state)
            notchWindow?.transitionToState(current)
        }
    }

    func getStatus() -> [String: Any] {
        return [
            "isRunning": isRunning,
            "device": device.deviceModel().displayName,
            "iosVersion": CoreServices.shared.systemVersionDouble(),
            "currentState": stateMachine.currentState.rawValue,
            "events": eventRouter.currentState()
        ]
    }
}

extension NotchWindow {
    var notchViewController: NotchViewController? {
        return rootViewController as? NotchViewController
    }
}
