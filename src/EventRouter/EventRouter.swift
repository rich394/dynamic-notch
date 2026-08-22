import Foundation
import MediaPlayer
import CoreBluetooth

/// Thread-safe event router for Dynamic Notch
final class EventRouter {

    static let shared = EventRouter()

    private let logger = DynamicNotchLogger.shared
    private let stateMachine = NotchStateMachine.shared
    private let queue = DispatchQueue(label: "com.dynamicnotch.eventrouter", attributes: .concurrent)

    private var musicObserver: NSObjectProtocol?
    private var batteryObserver: NSObjectProtocol?
    private var bluetoothManager: CBCentralManager?
    private var bluetoothDelegate: BluetoothDelegate?

    private var _isMusicActive = false
    private var _isCharging = false
    private var _connectedDevices: [String] = []

    var isMusicActive: Bool { queue.sync { _isMusicActive } }
    var isCharging: Bool { queue.sync { _isCharging } }
    var connectedDevices: [String] { queue.sync { _connectedDevices } }

    private init() {}

    func startMonitoring() {
        logger.info("Starting event monitoring", category: .events)
        startMusicMonitoring()
        startChargingMonitoring()
        startBluetoothMonitoring()
    }

    func stopMonitoring() {
        logger.info("Stopping event monitoring", category: .events)

        if let observer = musicObserver {
            NotificationCenter.default.removeObserver(observer)
            musicObserver = nil
        }

        if let observer = batteryObserver {
            NotificationCenter.default.removeObserver(observer)
            batteryObserver = nil
        }

        bluetoothManager?.stopScan()
        bluetoothManager = nil
        bluetoothDelegate = nil
    }

    private func startMusicMonitoring() {
        musicObserver = NotificationCenter.default.addObserver(
            forName: .MPNowPlayingInfoCenterDidBecomeActive,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.updateMusicState()
        }

        updateMusicState()
    }

    private func updateMusicState() {
        let center = MPNowPlayingInfoCenter.default()
        let info = center.nowPlayingInfo

        let hasMusic = info != nil && (info?[MPNowPlayingInfoPropertyPlaybackRate] as? Double ?? 0) > 0

        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            let wasActive = self._isMusicActive
            self._isMusicActive = hasMusic

            if hasMusic && !wasActive {
                let title = info?[MPMediaItemPropertyTitle] as? String ?? "Unknown"
                let artist = info?[MPMediaItemPropertyArtist] as? String ?? "Unknown"
                self.logger.info("Music started: \(title) by \(artist)", category: .events)
                DispatchQueue.main.async {
                    self.stateMachine.processEvent(.musicActive(title: title, artist: artist))
                }
            } else if !hasMusic && wasActive {
                self.logger.info("Music stopped", category: .events)
                DispatchQueue.main.async {
                    self.stateMachine.processEvent(.musicStopped)
                }
            }
        }
    }

    private func startChargingMonitoring() {
        UIDevice.current.isBatteryMonitoringEnabled = true

        batteryObserver = NotificationCenter.default.addObserver(
            forName: UIDevice.batteryStateDidChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.updateChargingState()
        }

        updateChargingState()
    }

    private func updateChargingState() {
        let state = UIDevice.current.batteryState
        let charging = state == .charging || state == .full

        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            let wasCharging = self._isCharging
            self._isCharging = charging

            if charging && !wasCharging {
                self.logger.info("Charging started", category: .events)
                DispatchQueue.main.async {
                    self.stateMachine.processEvent(.chargingStarted)
                }
            } else if !charging && wasCharging {
                self.logger.info("Charging stopped", category: .events)
                DispatchQueue.main.async {
                    self.stateMachine.processEvent(.chargingStopped)
                }
            }
        }
    }

    private func startBluetoothMonitoring() {
        // Check Bluetooth authorization before starting
        let authorization = CBCentralManager.authorization
        guard authorization == .allowedAlways || authorization == .notDetermined else {
            logger.warning("Bluetooth not authorized: \(authorization.rawValue)", category: .events)
            return
        }

        let delegate = BluetoothDelegate()
        bluetoothDelegate = delegate
        bluetoothManager = CBCentralManager(delegate: delegate, queue: nil)

        delegate.onDeviceConnected = { [weak self] name in
            self?.handleBluetoothConnected(name: name)
        }

        delegate.onDeviceDisconnected = { [weak self] name in
            self?.handleBluetoothDisconnected(name: name)
        }
    }

    private func handleBluetoothConnected(name: String) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            guard !self._connectedDevices.contains(name) else { return }
            self._connectedDevices.append(name)
            self.logger.info("Bluetooth connected: \(name)", category: .events)
            DispatchQueue.main.async {
                self.stateMachine.processEvent(.bluetoothConnected(name: name))
            }
        }
    }

    private func handleBluetoothDisconnected(name: String) {
        queue.async(flags: .barrier) { [weak self] in
            guard let self = self else { return }
            self._connectedDevices.removeAll { $0 == name }
            self.logger.info("Bluetooth disconnected: \(name)", category: .events)

            if self._connectedDevices.isEmpty {
                DispatchQueue.main.async {
                    self.stateMachine.processEvent(.bluetoothDisconnected)
                }
            }
        }
    }

    func currentState() -> [String: Any] {
        return [
            "musicActive": isMusicActive,
            "charging": isCharging,
            "connectedDevices": connectedDevices,
            "notchState": stateMachine.currentState.rawValue
        ]
    }
}

final class BluetoothDelegate: NSObject, CBCentralManagerDelegate {

    var onDeviceConnected: ((String) -> Void)?
    var onDeviceDisconnected: ((String) -> Void)?

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            central.scanForPeripherals(withServices: nil, options: nil)
        }
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String: Any], rssi RSSI: NSNumber) {
        let name = peripheral.name ?? peripheral.identifier.uuidString
        onDeviceConnected?(name)
    }

    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        let name = peripheral.name ?? peripheral.identifier.uuidString
        onDeviceDisconnected?(name)
    }
}
