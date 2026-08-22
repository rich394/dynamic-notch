import UIKit

/// Geometry calculations for Dynamic Notch
/// Handles device-specific positioning and sizing
final class NotchGeometry {

    static let shared = NotchGeometry()

    private let logger = DynamicNotchLogger.shared
    private let device = DeviceIdentifier.shared

    struct Geometry {
        let notchWidth: CGFloat
        let notchHeight: CGFloat
        let expandedWidth: CGFloat
        let expandedHeight: CGFloat
        let centerX: CGFloat
        let topOffset: CGFloat
        let safeAreaTop: CGFloat
        let safeAreaBottom: CGFloat
        let screenWidth: CGFloat
        let screenHeight: CGFloat
        let scale: CGFloat
    }

    struct NotchFrame {
        var x: CGFloat
        var y: CGFloat
        var width: CGFloat
        var height: CGFloat
    }

    private init() {}

    func calculate() -> Geometry {
        let screen = device.screenDimensions()
        let safeArea = device.safeAreaInsets()

        let notchWidth: CGFloat = 130
        let notchHeight: CGFloat = safeArea.top
        let expandedWidth: CGFloat = min(screen.width - 40, 350)
        let expandedHeight: CGFloat = 144

        let geometry = Geometry(
            notchWidth: notchWidth,
            notchHeight: notchHeight,
            expandedWidth: expandedWidth,
            expandedHeight: expandedHeight,
            centerX: screen.width / 2,
            topOffset: 0,
            safeAreaTop: safeArea.top,
            safeAreaBottom: safeArea.bottom,
            screenWidth: screen.width,
            screenHeight: screen.height,
            scale: screen.scale
        )

        logger.debug("Geometry calculated: \(notchWidth)x\(notchHeight)", category: .geometry)
        return geometry
    }

    func collapsedFrame() -> NotchFrame {
        let geo = calculate()
        return NotchFrame(
            x: (geo.screenWidth - geo.notchWidth) / 2,
            y: 0,
            width: geo.notchWidth,
            height: geo.notchHeight
        )
    }

    func expandedFrame() -> NotchFrame {
        let geo = calculate()
        return NotchFrame(
            x: (geo.screenWidth - geo.expandedWidth) / 2,
            y: 0,
            width: geo.expandedWidth,
            height: geo.safeAreaTop + geo.expandedHeight
        )
    }

    func frame(forState state: NotchStateMachine.NotchState) -> NotchFrame {
        switch state {
        case .collapsed, .inactive:
            return collapsedFrame()
        case .expanded:
            return expandedFrame()
        case .transitioning:
            return collapsedFrame()
        }
    }
}
