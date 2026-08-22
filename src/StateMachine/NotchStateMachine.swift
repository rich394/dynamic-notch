import Foundation

/// Thread-safe state machine for Dynamic Notch
final class NotchStateMachine {

    enum NotchState: String {
        case collapsed
        case expanded
        case transitioning
        case inactive
    }

    enum EventType {
        case musicActive(title: String, artist: String)
        case musicStopped
        case chargingStarted
        case chargingStopped
        case bluetoothConnected(name: String)
        case bluetoothDisconnected
        case timerStarted
        case timerStopped
        case manualExpand
        case manualCollapse
    }

    static let shared = NotchStateMachine()

    private let logger = DynamicNotchLogger.shared
    private let persistence = PersistenceManager.shared
    private let queue = DispatchQueue(label: "com.dynamicnotch.statemachine", attributes: .concurrent)

    private var _currentState: NotchState = .collapsed
    private var stateHistory: [(state: NotchState, timestamp: Date)] = []
    private let maxHistory = 50

    var onStateChange: ((NotchState, NotchState) -> Void)?
    var onEventDetected: ((EventType) -> Void)?

    var currentState: NotchState {
        queue.sync { _currentState }
    }

    private init() {
        _currentState = persistence.loadState()
        logger.info("State machine initialized: \(_currentState.rawValue)", category: .state)
    }

    func processEvent(_ event: EventType) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            let previousState = self._currentState
            let newState = self.nextState(for: event)

            guard newState != self._currentState else {
                self.logger.debug("No state change for event: \(String(describing: event))", category: .state)
                return
            }

            self._currentState = newState
            self.recordStateChange(from: previousState, to: newState)
            self.persistence.saveState(newState)

            self.logger.info("State: \(previousState.rawValue) -> \(newState.rawValue)", category: .state)

            DispatchQueue.main.async {
                self.onStateChange?(previousState, newState)
                self.onEventDetected?(event)
            }
        }
    }

    func forceCollapse() {
        processEvent(.manualCollapse)
    }

    func forceExpand() {
        processEvent(.manualExpand)
    }

    func isActive() -> Bool {
        return currentState != .inactive
    }

    func hasActiveContent() -> Bool {
        return currentState == .expanded
    }

    private func nextState(for event: EventType) -> NotchState {
        switch event {
        case .musicActive, .chargingStarted, .bluetoothConnected, .timerStarted:
            return .expanded
        case .musicStopped, .chargingStopped, .bluetoothDisconnected, .timerStopped:
            return .collapsed
        case .manualExpand:
            return .expanded
        case .manualCollapse:
            return .collapsed
        }
    }

    private func recordStateChange(from: NotchState, to: NotchState) {
        stateHistory.append((state: to, timestamp: Date()))
        if stateHistory.count > maxHistory {
            stateHistory.removeFirst()
        }
    }
}
