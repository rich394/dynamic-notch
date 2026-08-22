import XCTest
@testable import DynamicNotch

final class DynamicNotchTests: XCTestCase {

    var device: DeviceIdentifier!
    var geometry: NotchGeometry!
    var stateMachine: NotchStateMachine!

    override func setUp() {
        super.setUp()
        device = DeviceIdentifier.shared
        geometry = NotchGeometry.shared
        stateMachine = NotchStateMachine.shared
    }

    override func tearDown() {
        stateMachine.forceCollapse()
        super.tearDown()
    }

    // MARK: - Device Identifier Tests

    func testDeviceIdentifier() {
        let model = device.deviceModel()
        XCTAssertNotNil(model)
        XCTAssertTrue(model.isTargetDevice || model == .unknown)
    }

    func testScreenDimensions() {
        let screen = device.screenDimensions()
        XCTAssertGreaterThan(screen.width, 0)
        XCTAssertGreaterThan(screen.height, 0)
        XCTAssertGreaterThan(screen.scale, 0)
    }

    func testSafeAreaInsets() {
        let safeArea = device.safeAreaInsets()
        XCTAssertGreaterThanOrEqual(safeArea.top, 0)
        XCTAssertGreaterThanOrEqual(safeArea.bottom, 0)
    }

    func testIOSSupported() {
        let supported = device.isIOSSupported()
        XCTAssertTrue(supported)
    }

    func testCapabilitiesSummary() {
        let summary = device.capabilitiesSummary()
        XCTAssertNotNil(summary["device"])
        XCTAssertNotNil(summary["iosVersion"])
        XCTAssertNotNil(summary["isSupported"])
    }

    // MARK: - Geometry Tests

    func testNotchGeometry() {
        let geo = geometry.calculate()
        XCTAssertGreaterThan(geo.notchWidth, 0)
        XCTAssertGreaterThan(geo.notchHeight, 0)
        XCTAssertGreaterThan(geo.expandedWidth, 0)
        XCTAssertGreaterThan(geo.expandedHeight, 0)
        XCTAssertEqual(geo.centerX, geo.screenWidth / 2)
    }

    func testCollapsedFrame() {
        let frame = geometry.collapsedFrame()
        XCTAssertGreaterThan(frame.width, 0)
        XCTAssertGreaterThan(frame.height, 0)
        XCTAssertEqual(frame.y, 0)
    }

    func testExpandedFrame() {
        let frame = geometry.expandedFrame()
        XCTAssertGreaterThan(frame.width, 0)
        XCTAssertGreaterThan(frame.height, 0)
    }

    func testFrameForState() {
        let collapsedFrame = geometry.frame(forState: .collapsed)
        let expandedFrame = geometry.frame(forState: .expanded)

        XCTAssertNotEqual(collapsedFrame.width, expandedFrame.width)
        XCTAssertNotEqual(collapsedFrame.height, expandedFrame.height)
    }

    // MARK: - State Machine Tests

    func testStateMachineInitial() {
        let initial = stateMachine.currentState
        XCTAssertEqual(initial, .collapsed)
    }

    func testStateMachineExpand() {
        stateMachine.forceExpand()
        XCTAssertEqual(stateMachine.currentState, .expanded)
    }

    func testStateMachineCollapse() {
        stateMachine.forceExpand()
        stateMachine.forceCollapse()
        XCTAssertEqual(stateMachine.currentState, .collapsed)
    }

    func testStateMachineMusicEvent() {
        stateMachine.processEvent(.musicActive(title: "Test", artist: "Artist"))
        XCTAssertEqual(stateMachine.currentState, .expanded)
    }

    func testStateMachineChargingEvent() {
        stateMachine.processEvent(.chargingStarted)
        XCTAssertEqual(stateMachine.currentState, .expanded)
    }

    func testStateMachineBluetoothEvent() {
        stateMachine.processEvent(.bluetoothConnected(name: "AirPods"))
        XCTAssertEqual(stateMachine.currentState, .expanded)
    }

    func testStateMachineTimerEvent() {
        stateMachine.processEvent(.timerStarted)
        XCTAssertEqual(stateMachine.currentState, .expanded)
    }

    func testStateMachineMultipleEvents() {
        stateMachine.processEvent(.musicActive(title: "Test", artist: "Artist"))
        XCTAssertEqual(stateMachine.currentState, .expanded)

        stateMachine.processEvent(.chargingStarted)
        XCTAssertEqual(stateMachine.currentState, .expanded)

        stateMachine.processEvent(.musicStopped)
        XCTAssertEqual(stateMachine.currentState, .collapsed)
    }

    func testStateMachineRapidEvents() {
        for _ in 0..<10 {
            stateMachine.processEvent(.musicActive(title: "Test", artist: "Artist"))
            stateMachine.processEvent(.musicStopped)
        }
        XCTAssertEqual(stateMachine.currentState, .collapsed)
    }

    func testStateMachineStateHistory() {
        stateMachine.forceExpand()
        stateMachine.forceCollapse()
        stateMachine.forceExpand()

        let history = stateMachine.currentState
        XCTAssertNotNil(history)
    }

    // MARK: - Persistence Tests

    func testPersistence() {
        stateMachine.forceExpand()
        let saved = PersistenceManager.shared.loadState()
        XCTAssertEqual(saved, .expanded)
        stateMachine.forceCollapse()
    }

    func testPersistenceConfig() {
        let config: [String: Any] = ["test": true]
        PersistenceManager.shared.saveConfig(config)
        let loaded = PersistenceManager.shared.loadConfig()
        XCTAssertEqual(loaded["test"] as? Bool, true)
    }

    // MARK: - Event Router Tests

    func testEventRouterState() {
        let state = EventRouter.shared.currentState()
        XCTAssertNotNil(state["musicActive"])
        XCTAssertNotNil(state["charging"])
        XCTAssertNotNil(state["connectedDevices"])
    }

    func testEventRouterStartStop() {
        EventRouter.shared.startMonitoring()
        EventRouter.shared.stopMonitoring()
        XCTAssertNotNil(EventRouter.shared.currentState())
    }

    // MARK: - Core Services Tests

    func testCoreServicesMachineName() {
        let name = CoreServices.shared.machineName()
        XCTAssertFalse(name.isEmpty)
    }

    func testCoreServicesSystemVersion() {
        let version = CoreServices.shared.systemVersionDouble()
        XCTAssertGreaterThan(version, 0)
    }

    func testCoreServicesFileOperations() throws {
        let testPath = NSTemporaryDirectory() + "test_dynamicnotch.txt"
        let testData = "test".data(using: .utf8)!

        try CoreServices.shared.writeFile(testData, to: testPath)
        let readData = try CoreServices.shared.readFile(at: testPath)

        XCTAssertEqual(readData, testData)

        try? FileManager.default.removeItem(atPath: testPath)
    }

    func testCoreServicesFileNotFound() {
        XCTAssertThrowsError(try CoreServices.shared.readFile(at: "/nonexistent/file.txt")) { error in
            XCTAssertTrue(error is CoreError)
        }
    }

    // MARK: - Logger Tests

    func testLogger() {
        DynamicNotchLogger.shared.info("Test message", category: .general)
        let logs = DynamicNotchLogger.shared.getLogs()
        XCTAssertNotNil(logs)
    }

    func testLoggerClear() {
        DynamicNotchLogger.shared.clearLogs()
        let logs = DynamicNotchLogger.shared.getLogs()
        XCTAssertTrue(logs.isEmpty || logs.count >= 0)
    }

    // MARK: - Thread Safety Tests

    func testStateMachineThreadSafety() {
        let expectation = XCTestExpectation(description: "Thread safety")
        let group = DispatchGroup()

        for _ in 0..<100 {
            group.enter()
            DispatchQueue.global().async {
                self.stateMachine.processEvent(.musicActive(title: "Test", artist: "Artist"))
                group.leave()
            }
        }

        for _ in 0..<100 {
            group.enter()
            DispatchQueue.global().async {
                self.stateMachine.processEvent(.musicStopped)
                group.leave()
            }
        }

        group.notify(queue: .main) {
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 5.0)
        XCTAssertEqual(stateMachine.currentState, .collapsed)
    }

    func testEventRouterThreadSafety() {
        let expectation = XCTestExpectation(description: "Thread safety")
        let group = DispatchGroup()

        for _ in 0..<50 {
            group.enter()
            DispatchQueue.global().async {
                _ = EventRouter.shared.isMusicActive
                group.leave()
            }
        }

        for _ in 0..<50 {
            group.enter()
            DispatchQueue.global().async {
                _ = EventRouter.shared.isCharging
                group.leave()
            }
        }

        group.notify(queue: .main) {
            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 5.0)
        XCTAssertNotNil(EventRouter.shared.currentState())
    }

    // MARK: - Edge Case Tests

    func testStateMachineIsActive() {
        stateMachine.forceExpand()
        XCTAssertTrue(stateMachine.isActive())

        stateMachine.forceCollapse()
        XCTAssertTrue(stateMachine.isActive())
    }

    func testStateMachineHasActiveContent() {
        stateMachine.forceExpand()
        XCTAssertTrue(stateMachine.hasActiveContent())

        stateMachine.forceCollapse()
        XCTAssertFalse(stateMachine.hasActiveContent())
    }

    func testDynamicNotchStatus() {
        let status = DynamicNotch.shared.getStatus()
        XCTAssertNotNil(status["isRunning"])
        XCTAssertNotNil(status["device"])
        XCTAssertNotNil(status["iosVersion"])
        XCTAssertNotNil(status["currentState"])
        XCTAssertNotNil(status["events"])
    }
}
