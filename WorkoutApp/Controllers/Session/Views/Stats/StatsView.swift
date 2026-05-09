//
//  StatsView.swift
//  WorkoutApp
//
//  Created by Егор Халиков on 02.05.2026.
//

import UIKit

final class StatsView: WABaseInfoView {

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 15
        return stackView
    }()
    
    func configure(with items: [StatsItem]) {
        items.forEach { item in
            let itemView = StatsItemView()
            itemView.configure(with: item)
            stackView.addArrangedSubview(itemView)
        }
    }
    
}

extension StatsView {
    override func setupViews() {
        super.setupViews()
        
        setupView(stackView)
    }
    
    override func constraintViews() {
        super.constraintViews()
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 15),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -15),
        ])
    }
    
    override func configureAppearance() {
        super.configureAppearance()
        
        
    }
}
