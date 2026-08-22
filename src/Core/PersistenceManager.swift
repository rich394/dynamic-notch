import Foundation

final class PersistenceManager {

    static let shared = PersistenceManager()

    private let logger = DynamicNotchLogger.shared
    private let core = CoreServices.shared

    private let stateKey = "dynamicnotch.state"
    private let configKey = "dynamicnotch.config"

    private init() {}

    func saveState(_ state: NotchStateMachine.NotchState) {
        UserDefaults.standard.set(state.rawValue, forKey: stateKey)
        logger.debug("State saved: \(state.rawValue)", category: .persistence)
    }

    func loadState() -> NotchStateMachine.NotchState {
        guard let raw = UserDefaults.standard.string(forKey: stateKey),
              let state = NotchStateMachine.NotchState(rawValue: raw) else {
            return .collapsed
        }
        return state
    }

    func saveConfig(_ config: [String: Any]) {
        UserDefaults.standard.set(config, forKey: configKey)
        logger.debug("Config saved", category: .persistence)
    }

    func loadConfig() -> [String: Any] {
        return UserDefaults.standard.dictionary(forKey: configKey) ?? [:]
    }
}
