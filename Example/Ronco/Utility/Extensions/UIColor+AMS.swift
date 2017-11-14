//
//  UIColor+AMS.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

extension UIColor {
    
    static func navigationBarColor() -> UIColor {
        return UIColor.white
    }
    
    static func backgroundColor() -> UIColor {
        return UIColor(red: 242, green: 247, blue: 250)
    }
    
    static func amsLightBrownColor() -> UIColor {
        return UIColor(netHex: 0xBCAAA4)
    }
    
    static func amsBrownColor() -> UIColor {
        return UIColor(netHex: 0x795548)
    }
    
    static func amsHeaderBackground() -> UIColor {
        return UIColor(red: 242, green: 247, blue: 250)
    }
   
    static func navigationBarTintColor() -> UIColor {
        return UIColor(netHex: 0x283D4D)
    }
    
    static func amsSegmentedControlSelectedColor() -> UIColor {
        return UIColor(red: 40, green: 61, blue: 77)
    }
    
    static func amsSegmentedControlUnselectedColor() -> UIColor {
        return UIColor(red: 62, green: 88, blue: 107)
    }
    
    convenience init(red: Int, green: Int, blue: Int) {
        assert(red >= 0 && red <= 255, "Invalid red component")
        assert(green >= 0 && green <= 255, "Invalid green component")
        assert(blue >= 0 && blue <= 255, "Invalid blue component")
        
        self.init(red: CGFloat(red) / 255.0, green: CGFloat(green) / 255.0, blue: CGFloat(blue) / 255.0, alpha: 1.0)
    }
    
    convenience init(netHex:Int) {
        self.init(red:(netHex >> 16) & 0xff, green:(netHex >> 8) & 0xff, blue:netHex & 0xff)
    }
    
}
