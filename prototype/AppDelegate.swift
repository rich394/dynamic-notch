//
//  AppDelegate.swift
//  Dynamic Notch Prototype
//
//  Phase 05: UI Engineer
//  Date: 2026-08-22
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    // MARK: - Properties
    
    var window: NotchWindow?
    
    // MARK: - UIApplicationDelegate
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        // Create notch window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            window = NotchWindow(windowScene: windowScene)
        }
        
        // Demo: Show music content after 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.window?.showMusicContent(title: "Song Title", artist: "Artist Name")
        }
        
        // Demo: Collapse after 5 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.window?.collapse()
        }
        
        return true
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        // Cleanup
    }
}
