import UIKit
// Модель для фичи (текст + иконка)
struct Feature {
    let textKey: String // ключ для локализации
    let iconName: String // имя иконки в ассетах
}

// Кастомный UIView для списка фич
class FeaturesListView: UIView {
    private let stackView = UIStackView()
    private var featureRows: [UIView] = []
    private var expanded = false
    
    var onToggle: ((Bool) -> Void)?
    
    private let features: [Feature] = [
        Feature(textKey: "feature_1", iconName: "icon1"),
        Feature(textKey: "feature_2", iconName: "icon2"),
        Feature(textKey: "feature_3", iconName: "icon3"),
        Feature(textKey: "feature_4", iconName: "icon4"),
    ]
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupStack()
        setupFeatures()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupStack()
        setupFeatures()
    }
    
    private func setupStack() {
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor), // Важно — привязка к нижнему краю
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
    }
    
    private func setupFeatures() {
        // Удаляем старые
        featureRows.forEach { $0.removeFromSuperview() }
        featureRows = []
        
        let count = expanded ? features.count : 2
        
        for i in 0..<count {
            // Кнопка со стрелкой будет только на последней строке
            let isToggleRow = (i == count - 1)
            let row = createFeatureRow(feature: features[i], isToggleRow: isToggleRow)
            featureRows.append(row)
            stackView.addArrangedSubview(row)
        }
    }
    
    private func createFeatureRow(feature: Feature, isToggleRow: Bool) -> UIView {
        let row = UIView()
        row.translatesAutoresizingMaskIntoConstraints = false
        row.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = NSLocalizedString(feature.textKey, comment: "")
        
        let icon = UIImageView(image: UIImage(named: feature.iconName))
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.contentMode = .scaleAspectFit
        icon.widthAnchor.constraint(equalToConstant: 24).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 24).isActive = true
        
        let arrowImage = UIImageView(image: UIImage(systemName: expanded ? "chevron.up" : "chevron.down"))
        arrowImage.translatesAutoresizingMaskIntoConstraints = false
        arrowImage.contentMode = .scaleAspectFit
        arrowImage.tintColor = .systemBlue
        arrowImage.widthAnchor.constraint(equalToConstant: 24).isActive = true
        arrowImage.heightAnchor.constraint(equalToConstant: 24).isActive = true
        
        let hStack = UIStackView(arrangedSubviews: [label, icon])
        hStack.axis = .horizontal
        hStack.spacing = 8
        hStack.alignment = .center
        hStack.distribution = .fillProportionally
        hStack.translatesAutoresizingMaskIntoConstraints = false
        
        row.addSubview(hStack)
        if isToggleRow {
            row.addSubview(arrowImage)
        }
        
        NSLayoutConstraint.activate([
            hStack.leadingAnchor.constraint(equalTo: row.leadingAnchor, constant: 16),
            isToggleRow ?
                hStack.trailingAnchor.constraint(equalTo: arrowImage.leadingAnchor, constant: -8) :
                hStack.trailingAnchor.constraint(equalTo: row.trailingAnchor, constant: -16),
            hStack.centerYAnchor.constraint(equalTo: row.centerYAnchor)
        ])
        
        if isToggleRow {
            NSLayoutConstraint.activate([
                arrowImage.trailingAnchor.constraint(equalTo: row.trailingAnchor, constant: -16),
                arrowImage.centerYAnchor.constraint(equalTo: row.centerYAnchor)
            ])
            
            // Делаем всю строку кликабельной
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(toggleTapped))
            row.addGestureRecognizer(tapGesture)
            row.isUserInteractionEnabled = true
        }
        
        return row
    }
    
    
    @objc private func toggleTapped() {
        expanded.toggle()
        setupFeatures()
        onToggle?(expanded)
    }
}
