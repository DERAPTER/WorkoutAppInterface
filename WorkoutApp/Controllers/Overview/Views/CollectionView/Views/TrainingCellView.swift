//
//  TrainingCellView.swift
//  WorkoutApp
//
//  Created by Егор Халиков on 08.05.2026.
//

import UIKit

enum CellRoundedType {
    case top, bottom, all, notRounded
}

final class TrainingCellView: UICollectionViewCell {
    
    static let id = "TrainingCellView"
    
    private let chekmarkView: UIImageView = {
        let view = UIImageView()
        view.image = R.Images.Overview.CheckmarkNotDone
        return view
    }()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 3
        return stackView
    }()
    
    private let title: UILabel = {
        let label = UILabel()
        label.font = R.Fonts.helveticaRegular(with: 17)
        label.textColor = R.Colors.titleGray
        return label
    }()
    
    private let subtitle: UILabel = {
        let label = UILabel()
        label.font = R.Fonts.helveticaRegular(with: 13)
        label.textColor = R.Colors.inactive
        return label
    }()
    
    private let rightArrowView: UIImageView = {
        let view = UIImageView()
        view.image = R.Images.Overview.rightArrow
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupViews()
        constraintViews()
        configureAppearance()
    }
    
    required init?(coder: NSCoder) {
        super.init(frame: .zero)
        
        setupViews()
        constraintViews()
        configureAppearance()
    }
    
    func configure(with title: String, subtitle: String, isDone: Bool, roundedType: CellRoundedType) {
        self.title.text = title
        self.subtitle.text = subtitle
        self.chekmarkView.image = isDone ? R.Images.Overview.CheckmarkDone : R.Images.Overview.CheckmarkNotDone
        
        switch roundedType {
        case .top:
            self.roundCorners([.topLeft, .topRight], radius: 5)
        case .bottom:
            self.roundCorners([.bottomLeft, .bottomRight], radius: 5)
        case .all:
            self.roundCorners([.allCorners], radius: 5)
        case .notRounded:
            self.roundCorners([.allCorners], radius: 0)
        }
    }
    
}

private extension TrainingCellView {
    func setupViews() {
        setupView(chekmarkView)
        setupView(stackView)
        stackView.addArrangedSubview(title)
        stackView.addArrangedSubview(subtitle)
        setupView(rightArrowView)
    }
    
    func constraintViews() {
        NSLayoutConstraint.activate([
            chekmarkView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 15),
            chekmarkView.centerYAnchor.constraint(equalTo: centerYAnchor),
            chekmarkView.heightAnchor.constraint(equalToConstant: 28),
            chekmarkView.widthAnchor.constraint(equalTo: chekmarkView.heightAnchor),
            
            stackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: chekmarkView.trailingAnchor, constant: 15),
            stackView.trailingAnchor.constraint(equalTo: rightArrowView.leadingAnchor, constant: -15),
            
            rightArrowView.centerYAnchor.constraint(equalTo: centerYAnchor),
            rightArrowView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -15),
            rightArrowView.heightAnchor.constraint(equalToConstant: 12),
            rightArrowView.widthAnchor.constraint(equalToConstant: 7),
        ])
    }
    
    func configureAppearance() {
        backgroundColor = .white
    }
}
