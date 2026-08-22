import UIKit

/// View controller for Dynamic Notch content
final class NotchViewController: UIViewController {

    private var currentState: NotchStateMachine.NotchState = .collapsed

    private let collapsedView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray3
        view.layer.cornerRadius = 17
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let expandedView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.layer.cornerRadius = 20
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()

    private let musicTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .label
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let musicArtistLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let iconView: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
        let image = UIImage(systemName: "music.note", withConfiguration: config)
        let view = UIImageView(image: image)
        view.tintColor = .white
        view.contentMode = .scaleAspectFit
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
    }

    private func setupViews() {
        view.addSubview(collapsedView)
        view.addSubview(expandedView)
        collapsedView.addSubview(iconView)
        expandedView.addSubview(musicTitleLabel)
        expandedView.addSubview(musicArtistLabel)

        let geo = NotchGeometry.shared.calculate()

        NSLayoutConstraint.activate([
            collapsedView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            collapsedView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            collapsedView.widthAnchor.constraint(equalToConstant: geo.notchWidth),
            collapsedView.heightAnchor.constraint(equalToConstant: geo.notchHeight),

            iconView.centerXAnchor.constraint(equalTo: collapsedView.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: collapsedView.centerYAnchor),

            expandedView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            expandedView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            expandedView.topAnchor.constraint(equalTo: view.topAnchor),
            expandedView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            musicTitleLabel.topAnchor.constraint(equalTo: expandedView.topAnchor, constant: geo.safeAreaTop),
            musicTitleLabel.leadingAnchor.constraint(equalTo: expandedView.leadingAnchor, constant: 16),
            musicTitleLabel.trailingAnchor.constraint(equalTo: expandedView.trailingAnchor, constant: -16),

            musicArtistLabel.topAnchor.constraint(equalTo: musicTitleLabel.bottomAnchor, constant: 4),
            musicArtistLabel.leadingAnchor.constraint(equalTo: expandedView.leadingAnchor, constant: 16),
            musicArtistLabel.trailingAnchor.constraint(equalTo: expandedView.trailingAnchor, constant: -16)
        ])
    }

    func transitionTo(state: NotchStateMachine.NotchState, frame: NotchGeometry.NotchFrame) {
        currentState = state

        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: [.curveEaseInOut]) {
            self.view.frame = CGRect(x: frame.x, y: frame.y, width: frame.width, height: frame.height)

            switch state {
            case .collapsed, .inactive:
                self.collapsedView.isHidden = false
                self.expandedView.isHidden = true
            case .expanded:
                self.collapsedView.isHidden = true
                self.expandedView.isHidden = false
            case .transitioning:
                break
            }
        }
    }

    func updateMusicContent(title: String, artist: String) {
        musicTitleLabel.text = title
        musicArtistLabel.text = artist
    }
}
