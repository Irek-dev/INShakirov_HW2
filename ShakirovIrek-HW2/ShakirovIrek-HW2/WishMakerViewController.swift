import UIKit

final class WishMakerViewController: UIViewController {
    // MARK: Элементы интерфейса
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let slidersStack = UIStackView()
    private let toggleButton = UIButton(type: .system)
    
    // MARK: Слайдеры и значения цвета
    private var redSlider: CustomSlider!
    private var greenSlider: CustomSlider!
    private var blueSlider: CustomSlider!
    
    private var redValue: CGFloat = 0
    private var greenValue: CGFloat = 0
    private var blueValue: CGFloat = 0
    private var slidersHidden = false

    // MARK: Константы интерфейса
    private enum Constants {
        static let backgroundColor: UIColor = .systemBlue
        static let titleFontSize: CGFloat = 32
        static let descFontSize: CGFloat = 16

        static let topPadding: Double = 30
        static let spacing: Double = 20
        static let horizontalPadding: Double = 20

        static let stackBottom: Double = 40
        static let stackLeading: Double = 20
        static let stackCornerRadius: CGFloat = 12
        static let stackSpacing: CGFloat = 12

        static let sliderMin: Double = 0
        static let sliderMax: Double = 1

        static let buttonHeight: Double = 44
    }

    // MARK: Жизненный цикл
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    // MARK: Настройка интерфейса
    private func configureUI() {
        view.backgroundColor = Constants.backgroundColor
        configureTitle()
        configureDescription()
        configureSliders()
        configureButton()
    }

    private func configureTitle() {
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = "Wish Maker"
        titleLabel.font = UIFont.boldSystemFont(ofSize: Constants.titleFontSize)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center

        view.addSubview(titleLabel)

        titleLabel.pinCenterX(to: view)
        titleLabel.pinTop(to: view.safeAreaLayoutGuide.topAnchor, Constants.topPadding)
    }

    private func configureDescription() {
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.text = "Описание"
        descriptionLabel.font = UIFont.systemFont(ofSize: Constants.descFontSize)
        descriptionLabel.textColor = .white
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textAlignment = .center

        view.addSubview(descriptionLabel)

        descriptionLabel.pinTop(to: titleLabel.bottomAnchor, Constants.spacing)
        descriptionLabel.pinHorizontal(to: view, Constants.horizontalPadding)
        descriptionLabel.pinCenterX(to: view)
    }

    // MARK: Настройка слайдеров
    private func configureSliders() {
        slidersStack.translatesAutoresizingMaskIntoConstraints = false
        slidersStack.axis = .vertical
        slidersStack.spacing = Constants.stackSpacing
        slidersStack.layer.cornerRadius = Constants.stackCornerRadius
        slidersStack.clipsToBounds = true
        slidersStack.backgroundColor = UIColor(white: 1.0, alpha: 0.08)

        view.addSubview(slidersStack)

        redSlider = CustomSlider(title: "Red", min: Constants.sliderMin, max: Constants.sliderMax)
        greenSlider = CustomSlider(title: "Green", min: Constants.sliderMin, max: Constants.sliderMax)
        blueSlider = CustomSlider(title: "Blue", min: Constants.sliderMin, max: Constants.sliderMax)

        [redSlider, greenSlider, blueSlider].forEach { slidersStack.addArrangedSubview($0) }

        slidersStack.pinLeft(to: view, Constants.stackLeading)
        slidersStack.pinRight(to: view, Constants.stackLeading)
        slidersStack.pinBottom(to: view, Constants.stackBottom)

        updateBackgroundColor()
        configureSliderActions()
        configureSliderActions()
    }

    // MARK: Обработка событий слайдеров
    private func configureSliderActions() {
        redSlider.valueChanged = { [weak self] value in
            guard let self else { return }
            redValue = CGFloat(value)
            updateBackgroundColor()
        }
        greenSlider.valueChanged = { [weak self] value in
            guard let self else { return }
            greenValue = CGFloat(value)
            updateBackgroundColor()
        }
        blueSlider.valueChanged = { [weak self] value in
            guard let self else { return }
            blueValue = CGFloat(value)
            updateBackgroundColor()
        }
    }

    // MARK: Кнопка скрытия/показа слайдеров
    private func configureButton() {
        toggleButton.setTitle("Скрыть слайдеры", for: .normal)
        toggleButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        toggleButton.tintColor = .white
        toggleButton.backgroundColor = UIColor(white: 1.0, alpha: 0.2)
        toggleButton.layer.cornerRadius = 10

        view.addSubview(toggleButton)
        toggleButton.translatesAutoresizingMaskIntoConstraints = false

        toggleButton.pinCenterX(to: view)
        toggleButton.pinTop(to: slidersStack.topAnchor, -Constants.buttonHeight)
        toggleButton.setHeight(mode: .equal, Constants.buttonHeight)
        toggleButton.pinHorizontal(to: view, Constants.horizontalPadding)

        toggleButton.addTarget(self, action: #selector(toggleSlidersVisibility), for: .touchUpInside)
    }

    @objc
    private func toggleSlidersVisibility() {
        slidersHidden.toggle()
        slidersStack.isHidden = slidersHidden
        toggleButton.setTitle(slidersHidden ? "Показать слайдеры" : "Скрыть слайдеры", for: .normal)
    }

    // MARK: Изменение фона и текста описания
    private func updateBackgroundColor() {
        view.backgroundColor = UIColor(red: redValue, green: greenValue, blue: blueValue, alpha: 1.0)
    }
}
