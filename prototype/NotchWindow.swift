//
//  NotchWindow.swift
//  Dynamic Notch Prototype
//
//  Phase 05: UI Engineer
//  Date: 2026-08-22
//

import UIKit

/// Main window for Dynamic Notch overlay
class NotchWindow: UIWindow {
    
    // MARK: - Properties
    
    private let notchViewController: NotchViewController
    
    // MARK: - Initialization
    
    init(windowScene: UIWindowScene) {
        self.notchViewController = NotchViewController()
        
        super.init(windowScene: windowScene)
        
        setupWindow()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup
    
    private func setupWindow() {
        // Window level above status bar
        windowLevel = .statusBar + 1
        
        // Make background transparent
        backgroundColor = .clear
        
        // Set root view controller
        rootViewController = notchViewController
        
        // Make visible
        isHidden = false
        
        // Initial frame at top center
        updateFrame()
    }
    
    // MARK: - Frame Updates
    
    func updateFrame() {
        guard let screen = UIScreen.main else { return }
        
        let screenWidth = screen.bounds.width
        let screenHeight = screen.bounds.height
        
        // Notch dimensions (approximate)
        let notchWidth: CGFloat = 130
        let notchHeight: CGFloat = 34
        
        // Position at top center
        frame = CGRect(
            x: (screenWidth - notchWidth) / 2,
            y: 0,
            width: notchWidth,
            height: notchHeight
        )
        
        // Update safe area
        safeAreaInsets = UIEdgeInsets(
            top: 44,  // Status bar height
            left: 0,
            bottom: 0,
            right: 0
        )
    }
    
    // MARK: - Public Methods
    
    func expand() {
        notchViewController.expand()
    }
    
    func collapse() {
        notchViewController.collapse()
    }
    
    func showMusicContent(title: String, artist: String) {
        notchViewController.showMusicContent(title: title, artist: artist)
    }
}
