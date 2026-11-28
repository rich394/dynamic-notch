
import UIKit

final class NotchViewController: UIViewController {

    private var currentState: NotchStateMachine.NotchState = .collapsed

    private let island = UIView()
    private let leftIcon = UIImageView()
    private let rightIcon = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let testButton = UIButton(type: .system)

    private var musicTitle = ""
    private var musicArtist = ""
    private var lastSize = CGSize.zero

    private var isCharging: Bool {
        let state = UIDevice.current.batteryState
        return state == .charging || state == .full
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        island.backgroundColor = .black
        island.clipsToBounds = true
        island.layer.cornerRadius = 22
        island.layer.cornerCurve = .continuous

        island.layer.maskedCorners = [
            .layerMinXMaxYCorner,
            .layerMaxXMaxYCorner
        ]

        view.addSubview(island)

        for icon in [leftIcon, rightIcon] {
            icon.contentMode = .scaleAspectFit
            icon.tintColor = .systemGreen
            icon.alpha = 0
            island.addSubview(icon)
        }

        titleLabel.textColor = .white
        titleLabel.font = .systemFont(
            ofSize: 15,
            weight: .semibold
        )
        titleLabel.textAlignment = .center
        titleLabel.alpha = 0

        subtitleLabel.textColor = .lightGray
        subtitleLabel.font = .systemFont(ofSize: 12)
        subtitleLabel.textAlignment = .center
        subtitleLabel.alpha = 0

        island.addSubview(titleLabel)
        island.addSubview(subtitleLabel)

        testButton.setTitle(
            "Testar animação",
            for: .normal
        )

        testButton.addTarget(
            self,
            action: #selector(togglePreview),
            for: .touchUpInside
        )

        view.addSubview(testButton)

        UIDevice.current.isBatteryMonitoringEnabled = true

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(batteryChanged),
            name: UIDevice.batteryStateDidChangeNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(batteryChanged),
            name: UIDevice.batteryLevelDidChangeNotification,
            object: nil
        )
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        testButton.frame = CGRect(
            x: 20,
            y: view.bounds.midY - 25,
            width: view.bounds.width - 40,
            height: 50
        )

        if lastSize != view.bounds.size {
            lastSize = view.bounds.size
            render(animated: false)
        }
    }

    @objc private func togglePreview() {
        currentState = currentState == .expanded
            ? .collapsed
            : .expanded

        render(animated: true)
    }

    @objc private func batteryChanged() {
        render(animated: true)
    }

    func transitionTo(
        state: NotchStateMachine.NotchState
    ) {
        currentState = state

        if state == .collapsed {
            musicTitle = ""
            musicArtist = ""
        }

        render(animated: true)
    }

    func updateMusicContent(
        title: String,
        artist: String
    ) {
        musicTitle = title
        musicArtist = artist

        render(animated: true)
    }

    private func render(animated: Bool) {

        let charging = isCharging
        let expanded = currentState == .expanded || charging

        let width: CGFloat = expanded
            ? min(view.bounds.width - 24, 330)
            : min(view.bounds.width, 216)

        let height: CGFloat = charging
            ? 62
            : (expanded ? 100 : 34)

        let battery = UIDevice.current.batteryLevel

        if charging {
            leftIcon.image = UIImage(
                systemName: "bolt.circle.fill"
            )

            rightIcon.image = UIImage(
                systemName: "battery.100percent"
            )

            leftIcon.tintColor = .systemGreen
            rightIcon.tintColor = .systemGreen

            titleLabel.text = battery >= 0
                ? "Carregando · \(Int(battery * 100))%"
                : "Carregando"

            titleLabel.textColor = .systemGreen
            subtitleLabel.text = ""

        } else {
            leftIcon.image = UIImage(
                systemName: "music.note"
            )

            rightIcon.image = UIImage(
                systemName: "waveform"
            )

            leftIcon.tintColor = .white
            rightIcon.tintColor = .white

            titleLabel.textColor = .white

            titleLabel.text = musicTitle.isEmpty
                ? "Dynamic Notch"
                : musicTitle

            subtitleLabel.text = musicArtist.isEmpty
                ? "Prévia da animação"
                : musicArtist
        }

        let changes = {

            self.island.frame = CGRect(
                x: (self.view.bounds.width - width) / 2,
                y: 0,
                width: width,
                height: height
            )

            self.island.layer.cornerRadius =
                expanded ? 25 : 18

            self.leftIcon.frame = CGRect(
                x: 12,
                y: 8,
                width: 25,
                height: 25
            )

            self.rightIcon.frame = CGRect(
                x: width - 40,
                y: 8,
                width: 28,
                height: 25
            )

            self.titleLabel.frame = CGRect(
                x: 12,
                y: 38,
                width: width - 24,
                height: 22
            )

            self.subtitleLabel.frame = CGRect(
                x: 12,
                y: 63,
                width: width - 24,
                height: 22
            )

            self.leftIcon.alpha = expanded ? 1 : 0
            self.rightIcon.alpha = expanded ? 1 : 0
            self.titleLabel.alpha = expanded ? 1 : 0

            self.subtitleLabel.alpha =
                expanded && !charging ? 1 : 0
        }

        if animated {
            UIView.animate(
                withDuration: 0.45,
                delay: 0,
                usingSpringWithDamping: 0.78,
                initialSpringVelocity: 0.4,
                options: [
                    .beginFromCurrentState,
                    .allowUserInteraction
                ],
                animations: changes
            )
        } else {
            changes()
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
