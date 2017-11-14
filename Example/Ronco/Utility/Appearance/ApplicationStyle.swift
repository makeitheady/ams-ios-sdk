//
//  ApplicationStyle.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

internal struct ApplicationStyle {
    
    func apply() {
        applyNavigationStyle()
    }
    
    private func applyNavigationStyle() {
        UINavigationBar.appearance().setBackgroundImage(UIImage.fromColor(color: UIColor.navigationBarColor()), for: .default)
        UINavigationBar.appearance().tintColor = UIColor.navigationBarTintColor()
        UINavigationBar.appearance().shadowImage = UIImage()
    }
}
