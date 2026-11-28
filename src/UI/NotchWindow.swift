
import UIKit

final class NotchWindow: UIWindow {

    private let contentController = NotchViewController()

    override init(windowScene: UIWindowScene) {
        super.init(windowScene: windowScene)

        backgroundColor = .clear
        windowLevel = .statusBar + 1
        rootViewController = contentController

        updateFrame()
        isHidden = false
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func updateFrame() {
        if let scene = windowScene {
            frame = scene.coordinateSpace.bounds
        }
    }

    func transitionToState(
        _ state: NotchStateMachine.NotchState
    ) {
        contentController.transitionTo(state: state)
    }
}
