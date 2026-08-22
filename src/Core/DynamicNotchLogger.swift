import os.log
import Foundation

/// Centralized logging for Dynamic Notch
/// Uses os_log for performance and privacy
final class DynamicNotchLogger {

    static let shared = DynamicNotchLogger()

    private let subsystem = "com.dynamicnotch.app"
    private let queue = DispatchQueue(label: "com.dynamicnotch.logging", qos: .utility, attributes: .concurrent)

    private var _logs: [LogEntry] = []
    private let maxLogs = 1000

    enum LogLevel: String {
        case debug = "DEBUG"
        case info = "INFO"
        case warning = "WARN"
        case error = "ERROR"
        case critical = "CRIT"
    }

    struct LogEntry {
        let timestamp: Date
        let level: LogLevel
        let category: String
        let message: String
        let file: String
        let line: Int
    }

    enum Category: String {
        case general = "General"
        case geometry = "Geometry"
        case state = "State"
        case events = "Events"
        case ui = "UI"
        case animation = "Animation"
        case exploit = "Exploit"
        case mobileGestalt = "MobileGestalt"
        case persistence = "Persistence"
        case recovery = "Recovery"
    }

    private init() {}

    func debug(_ message: String, category: Category = .general, file: String = #file, line: Int = #line) {
        log(.debug, message: message, category: category, file: file, line: line)
    }

    func info(_ message: String, category: Category = .general, file: String = #file, line: Int = #line) {
        log(.info, message: message, category: category, file: file, line: line)
    }

    func warning(_ message: String, category: Category = .general, file: String = #file, line: Int = #line) {
        log(.warning, message: message, category: category, file: file, line: line)
    }

    func error(_ message: String, category: Category = .general, file: String = #file, line: Int = #line) {
        log(.error, message: message, category: category, file: file, line: line)
    }

    func critical(_ message: String, category: Category = .general, file: String = #file, line: Int = #line) {
        log(.critical, message: message, category: category, file: file, line: line)
    }

    private func log(_ level: LogLevel, message: String, category: Category, file: String, line: Int) {
        let fileName = URL(fileURLWithPath: file).lastPathComponent
        let entry = LogEntry(
            timestamp: Date(),
            level: level,
            category: category.rawValue,
            message: message,
            file: fileName,
            line: line
        )

        queue.async(flags: .barrier) { [weak self] in
            self?._logs.append(entry)
            if let count = self?._logs.count, let max = self?.maxLogs, count > max {
                self?._logs.removeFirst()
            }
        }

        let osLog = OSLog(subsystem: subsystem, category: category.rawValue)
        os_log("%{public}@", log: osLog, type: osLogType(for: level), "[\(level.rawValue)] \(message)")
    }

    private func osLogType(for level: LogLevel) -> OSLogType {
        switch level {
        case .debug: return .debug
        case .info: return .info
        case .warning: return .default
        case .error: return .error
        case .critical: return .fault
        }
    }

    func getLogs(for category: Category? = nil, level: LogLevel? = nil) -> [LogEntry] {
        queue.sync {
            _logs.filter { entry in
                if let category = category, entry.category != category.rawValue { return false }
                if let level = level, entry.level != level { return false }
                return true
            }
        }
    }

    func clearLogs() {
        queue.async(flags: .barrier) { [weak self] in
            self?._logs.removeAll()
        }
    }
}
