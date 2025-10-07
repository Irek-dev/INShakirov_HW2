import UIKit

final class CustomSlider: UIView {
    var valueChanged: ((Double) -> Void)?

    private let titleLabel = UILabel()
    private let valueLabel = UILabel()
    private let slider = UISlider()

    init(title: String, min: Double, max: Double) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        titleLabel.textColor = .white

        valueLabel.text = String(format: "%.2f", min)
        valueLabel.font = UIFont.systemFont(ofSize: 13)
        valueLabel.textColor = .white
        valueLabel.textAlignment = .right

        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)
        slider.value = Float(min)
        slider.addTarget(self, action: #selector(sliderDidChange), for: .valueChanged)
        slider.tintColor = .systemYellow

        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureUI() {
        backgroundColor = .clear

        addSubview(titleLabel)
        addSubview(valueLabel)
        addSubview(slider)

        titleLabel.pinTop(to: topAnchor, 8)
        titleLabel.pinLeft(to: leadingAnchor, 12)

        valueLabel.pinTop(to: topAnchor, 8)
        valueLabel.pinRight(to: trailingAnchor, 12)

        slider.pinTop(to: titleLabel.bottomAnchor, 8)
        slider.pinLeft(to: leadingAnchor, 12)
        slider.pinRight(to: trailingAnchor, 12)
        slider.pinBottom(to: bottomAnchor, 8)

        setHeight(mode: .equal, 64)
    }

    @objc
    private func sliderDidChange() {
        let value = Double(slider.value)
        valueLabel.text = String(format: "%.2f", value)
        valueChanged?(value)
    }
}
