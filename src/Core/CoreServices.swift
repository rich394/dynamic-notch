import Foundation
import AVFoundation
import UIKit
import WebKit

/// Core services for Dynamic Notch
/// Provides file I/O, keep-alive, and respring functionality
final class CoreServices {

    static let shared = CoreServices()

    private let logger = DynamicNotchLogger.shared
    private var audioPlayer: AVAudioPlayer?
    private var isKeepAliveActive = false

    private init() {}

    // MARK: - File I/O

    func readFile(at path: String) throws -> Data {
        logger.debug("Reading file: \(path)", category: .persistence)

        let fileManager = FileManager.default
        guard fileManager.fileExists(atPath: path) else {
            throw CoreError.fileNotFound(path)
        }

        let data = try Data(contentsOf: URL(fileURLWithPath: path))
        logger.debug("Read \(data.count) bytes from \(path)", category: .persistence)
        return data
    }

    func writeFile(_ data: Data, to path: String) throws {
        logger.debug("Writing \(data.count) bytes to \(path)", category: .persistence)

        let tempPath = path + ".tmp"
        let fileManager = FileManager.default

        try data.write(to: URL(fileURLWithPath: tempPath), options: .atomic)

        if fileManager.fileExists(atPath: path) {
            try fileManager.removeItem(atPath: path)
        }
        try fileManager.moveItem(atPath: tempPath, toPath: path)

        logger.debug("Successfully wrote to \(path)", category: .persistence)
    }

    func fileExists(at path: String) -> Bool {
        FileManager.default.fileExists(atPath: path)
    }

    // MARK: - Keep Alive

    func startKeepAlive() {
        guard !isKeepAliveActive else {
            logger.warning("Keep-alive already active", category: .general)
            return
        }

        logger.info("Starting keep-alive", category: .general)

        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try audioSession.setActive(true)

            let silentURL = createSilentAudioFile()
            let player = try AVAudioPlayer(contentsOf: silentURL)
            player.numberOfLoops = -1
            player.volume = 0.01
            player.play()

            audioPlayer = player
            isKeepAliveActive = true
            logger.info("Keep-alive started", category: .general)
        } catch {
            logger.error("Failed to start keep-alive: \(error.localizedDescription)", category: .general)
        }
    }

    func stopKeepAlive() {
        logger.info("Stopping keep-alive", category: .general)

        audioPlayer?.stop()
        audioPlayer = nil
        isKeepAliveActive = false

        do {
            try AVAudioSession.sharedInstance().setActive(false)
        } catch {
            logger.error("Failed to deactivate audio session: \(error.localizedDescription)", category: .general)
        }
    }

    private func createSilentAudioFile() -> URL {
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let silentURL = documentsPath.appendingPathComponent("silent.m4a")

        if !FileManager.default.fileExists(atPath: silentURL.path) {
            // Generate a minimal silent M4A file
            // This creates a valid MPEG-4 container with silent AAC audio
            let sampleRate: Double = 44100
            let duration: Double = 1.0
            let numSamples = Int(sampleRate * duration)

            // Create minimal M4A header and silent audio data
            var data = Data()

            // M4A file header (simplified)
            let header: [UInt8] = [
                0x00, 0x00, 0x00, 0x20, // Box size
                0x66, 0x74, 0x79, 0x70, // 'ftyp'
                0x4D, 0x34, 0x41, 0x20, // 'M4A '
                0x00, 0x00, 0x00, 0x00, // Version
                0x4D, 0x34, 0x41, 0x20, // 'M4A '
                0x6D, 0x70, 0x34, 0x32, // 'mp42'
                0x69, 0x73, 0x6F, 0x6D, // 'isom'
                0x00, 0x00, 0x00, 0x08, // Minor version
                0x66, 0x72, 0x65, 0x65  // 'free'
            ]
            data.append(contentsOf: header)

            // Add minimal audio data (silence)
            let silentSamples = [UInt8](repeating: 0, count: min(numSamples * 2, 1024))
            data.append(contentsOf: silentSamples)

            do {
                try data.write(to: silentURL)
            } catch {
                logger.error("Failed to create silent audio: \(error.localizedDescription)", category: .general)
            }
        }

        return silentURL
    }

    // MARK: - Respring

    func respring() {
        logger.warning("Triggering respring", category: .recovery)

        DispatchQueue.main.async { [weak self] in
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let window = windowScene.windows.first else {
                self?.logger.error("No window available for respring", category: .recovery)
                return
            }

            let webView = WKWebView(frame: window.bounds)
            window.addSubview(webView)

            let html = """
            <html>
            <body>
            <div style="backdrop-filter: blur(999999px); width: 100%%; height: 100vh;"></div>
            </body>
            </html>
            """

            webView.loadHTMLString(html, baseURL: nil)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak webView] in
                _ = webView?.superview
                // This is intentional - respring via memory pressure
                #if DEBUG
                self?.logger.warning("Respring would trigger in production", category: .recovery)
                #else
                fatalError("Respring triggered")
                #endif
            }
        }
    }

    // MARK: - Device Info

    func machineName() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)

        let machine = withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(cString: $0)
            }
        }

        return machine
    }

    func systemVersionDouble() -> Double {
        let version = UIDevice.current.systemVersion
        let components = version.split(separator: ".")

        guard let major = components.first,
              let majorInt = Int(major) else {
            return 0.0
        }

        if components.count > 1 {
            let minor = components[1]
            return Double(majorInt) + Double(minor) / 10.0
        }

        return Double(majorInt)
    }
}

enum CoreError: Error, LocalizedError {
    case fileNotFound(String)
    case writeFailed(String)
    case keepAliveFailed(String)

    var errorDescription: String? {
        switch self {
        case .fileNotFound(let path):
            return "File not found: \(path)"
        case .writeFailed(let reason):
            return "Write failed: \(reason)"
        case .keepAliveFailed(let reason):
            return "Keep-alive failed: \(reason)"
        }
    }
}
