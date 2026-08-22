//
//  DeviceIdentifier.swift
//  Dynamic Notch
//
//  Layer 2: Capability Layer - Device Identification
//  Phase 06: Implementation Agent
//  Date: 2026-08-22
//

import UIKit

/// Device identification and capability detection
final class DeviceIdentifier {
    
    // MARK: - Singleton
    
    static let shared = DeviceIdentifier()
    
    // MARK: - Properties
    
    private let logger = DynamicNotchLogger.shared
    private let core = CoreServices.shared
    
    // MARK: - Device Models
    
    enum DeviceModel: String {
        case iPhone11 = "iPhone12,1"
        case iPhone11Pro = "iPhone12,3"
        case iPhone11ProMax = "iPhone12,5"
        case unknown = "unknown"
        
        var displayName: String {
            switch self {
            case .iPhone11: return "iPhone 11"
            case .iPhone11Pro: return "iPhone 11 Pro"
            case .iPhone11ProMax: return "iPhone 11 Pro Max"
            case .unknown: return "Unknown Device"
            }
        }
        
        var isTargetDevice: Bool {
            switch self {
            case .iPhone11, .iPhone11Pro, .iPhone11ProMax:
                return true
            case .unknown:
                return false
            }
        }
    }
    
    // MARK: - Initialization
    
    private init() {}
    
    // MARK: - Public Methods
    
    /// Get current device model
    func deviceModel() -> DeviceModel {
        let machine = core.machineName()
        return DeviceModel(rawValue: machine) ?? .unknown
    }
    
    /// Check if device is supported (A13+)
    func isDeviceSupported() -> Bool {
        let model = deviceModel()
        let supported = model.isTargetDevice
        
        logger.info("Device \(model.displayName) supported: \(supported)", category: .general)
        return supported
    }
    
    /// Get device screen dimensions
    func screenDimensions() -> (width: CGFloat, height: CGFloat, scale: CGFloat) {
        let screen = UIScreen.main
        return (
            width: screen.bounds.width,
            height: screen.bounds.height,
            scale: screen.scale
        )
    }
    
    /// Get safe area insets
    func safeAreaInsets() -> UIEdgeInsets {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else {
            return UIEdgeInsets(top: 44, left: 0, bottom: 34, right: 0)
        }
        
        return window.safeAreaInsets
    }
    
    /// Check if iOS version is supported
    func isIOSSupported() -> Bool {
        let version = core.systemVersionDouble()
        let supported = version >= 27.0
        
        logger.info("iOS \(version) supported: \(supported)", category: .general)
        return supported
    }
    
    /// Get iOS build identifier
    func iOSBuildIdentifier() -> String {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        return "\(version.majorVersion).\(version.minorVersion).\(version.patchVersion)"
    }
    
    /// Check if device has Dynamic Island (for reference)
    func hasDynamicIsland() -> Bool {
        let model = deviceModel()
        switch model {
        case .iPhone11, .iPhone11Pro, .iPhone11ProMax:
            return false  // These devices have notch, not Dynamic Island
        case .unknown:
            return false
        }
    }
    
    /// Get device capabilities summary
    func capabilitiesSummary() -> [String: Any] {
        let model = deviceModel()
        let screen = screenDimensions()
        let safeArea = safeAreaInsets()
        
        return [
            "device": model.displayName,
            "machine": core.machineName(),
            "iosVersion": core.systemVersionDouble(),
            "screenWidth": screen.width,
            "screenHeight": screen.height,
            "screenScale": screen.scale,
            "safeAreaTop": safeArea.top,
            "safeAreaBottom": safeArea.bottom,
            "hasDynamicIsland": hasDynamicIsland(),
            "isSupported": isDeviceSupported()
        ]
    }
}
