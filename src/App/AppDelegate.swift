//
//  AppDelegate.swift
//  Dynamic Notch
//
//  UIKit AppDelegate — launches DynamicNotch coordinator
//  Phase 11 Fix: App Entry Point
//  Date: 2026-08-22
//

import UIKit

class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        DynamicNotch.shared.start()
        return true
    }

    func applicationWillTerminate(_ application: UIApplication) {
        DynamicNotch.shared.stop()
    }
}
