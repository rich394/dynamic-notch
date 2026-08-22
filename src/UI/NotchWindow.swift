import UIKit

/// UIWindow overlay for Dynamic Notch
final class NotchWindow: UIWindow {

    private let notchViewController: NotchViewController
    private let logger = DynamicNotchLogger.shared

    init(windowScene: UIWindowScene) {
        self.notchViewController = NotchViewController()
        super.init(windowScene: windowScene)
        setupWindow()
        setupSceneObservers()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupWindow() {
        windowLevel = .statusBar + 1
        backgroundColor = .clear
        rootViewController = notchViewController
        isHidden = false
        updateFrame()
        logger.info("NotchWindow created", category: .ui)
    }

    private func setupSceneObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(sceneDidDisconnect),
            name: UIScene.willDisconnectNotification,
            object: windowScene
        )
    }

    @objc private func sceneDidDisconnect() {
        logger.info("Scene disconnecting, cleaning up NotchWindow", category: .ui)
        isHidden = true
    }

    func updateFrame() {
        let geo = NotchGeometry.shared.collapsedFrame()
        frame = CGRect(x: geo.x, y: geo.y, width: geo.width, height: geo.height)
    }

    func transitionToState(_ state: NotchStateMachine.NotchState) {
        let frame = NotchGeometry.shared.frame(forState: state)
        notchViewController.transitionTo(state: state, frame: frame)
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        logger.info("NotchWindow deallocated", category: .ui)
    }
}
