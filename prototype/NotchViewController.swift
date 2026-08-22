//
//  NotchViewController.swift
//  Dynamic Notch Prototype
//
//  Phase 05: UI Engineer
//  Date: 2026-08-22
//

import UIKit

/// View controller for Dynamic Notch content
class NotchViewController: UIViewController {
    
    // MARK: - Properties
    
    private var isExpanded = false
    
    private let collapsedView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray3
        view.layer.cornerRadius = 17
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let expandedView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.layer.cornerRadius = 20
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()
    
    private let musicLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = .label
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
    }
    
    // MARK: - Setup
    
    private func setupViews() {
        view.addSubview(collapsedView)
        view.addSubview(expandedView)
        expandedView.addSubview(musicLabel)
        
        NSLayoutConstraint.activate([
            // Collapsed view
            collapsedView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            collapsedView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            collapsedView.widthAnchor.constraint(equalToConstant: 130),
            collapsedView.heightAnchor.constraint(equalToConstant: 34),
            
            // Expanded view
            expandedView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            expandedView.topAnchor.constraint(equalTo: view.topAnchor, constant: 44),
            expandedView.widthAnchor.constraint(equalToConstant: 300),
            expandedView.heightAnchor.constraint(equalToConstant: 100),
            
            // Music label
            musicLabel.centerXAnchor.constraint(equalTo: expandedView.centerXAnchor),
            musicLabel.centerYAnchor.constraint(equalTo: expandedView.centerYAnchor),
            musicLabel.leadingAnchor.constraint(equalTo: expandedView.leadingAnchor, constant: 16),
            musicLabel.trailingAnchor.constraint(equalTo: expandedView.trailingAnchor, constant: -16)
        ])
    }
    
    // MARK: - Public Methods
    
    func expand() {
        guard !isExpanded else { return }
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.collapsedView.isHidden = true
            self.expandedView.isHidden = false
            self.view.frame = CGRect(
                x: self.view.frame.origin.x,
                y: 0,
                width: 300,
                height: 144
            )
        } completion: { _ in
            self.isExpanded = true
        }
    }
    
    func collapse() {
        guard isExpanded else { return }
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.collapsedView.isHidden = false
            self.expandedView.isHidden = true
            self.view.frame = CGRect(
                x: self.view.frame.origin.x,
                y: 0,
                width: 130,
                height: 34
            )
        } completion: { _ in
            self.isExpanded = false
        }
    }
    
    func showMusicContent(title: String, artist: String) {
        musicLabel.text = "\(title) - \(artist)"
        expand()
    }
}
