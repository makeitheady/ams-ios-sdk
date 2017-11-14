//
//  UIFont+AMS.swift
//  ProlificAMSPrototype
//
//  Created by Jonathan Lazar on 9/12/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

internal extension UIFont {
    static func graphikMediumFont(ofSize size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "Graphik-Medium", size: size) else {
            fatalError("Expected font resource not found.")
        }
        
        return font
    }
    
    static func graphikRegularFont(ofSize size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "Graphik-Regular", size: size) else {
            fatalError("Expected font resource not found.")
        }
        
        return font
    }
    
    static func foundersGroteskBoldFont(ofSize size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "FoundersGrotesk-Bold", size: size) else {
            fatalError("Expected font resource not found.")
        }
        
        return font
    }
}
