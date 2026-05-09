//
//  SettingsController.swift
//  WorkoutApp
//
//  Created by Егор Халиков on 30.04.2026.
//

import UIKit

class SettingsController: WABaseController {
    
}

extension SettingsController {
    override func setupViews() {
        super.setupViews()
        
        
    }
    
    override func constraintViews() {
        super.constraintViews()
        
        
    }
    
    override func configureAppearance() {
        super.configureAppearance()
        
        title = R.Strings.NavBar.settings
        navigationController?.tabBarItem.title = R.Strings.TabBar.title(for: .settings)
    }
}
