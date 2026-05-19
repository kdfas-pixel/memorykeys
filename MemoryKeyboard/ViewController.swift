import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.07, green: 0.07, blue: 0.1, alpha: 1)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        let emoji = UILabel()
        emoji.text = "⌨️"
        emoji.font = .systemFont(ofSize: 60)

        let title = UILabel()
        title.text = "MemoryKeys"
        title.font = .systemFont(ofSize: 22, weight: .semibold)
        title.textColor = .white

        let sub = UILabel()
        sub.text = "Go to Settings → General → Keyboard\n→ Keyboards → Add New Keyboard\n→ MemoryKeys\n\nThen enable Allow Full Access."
        sub.numberOfLines = 0
        sub.textAlignment = .center
        sub.font = .systemFont(ofSize: 14)
        sub.textColor = UIColor.white.withAlphaComponent(0.6)

        let btn = UIButton(type: .system)
        btn.setTitle("Open Settings", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        btn.addTarget(self, action: #selector(openSettings), for: .touchUpInside)

        [emoji, title, sub, btn].forEach { stack.addArrangedSubview($0) }

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
        ])
    }

    @objc func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}
