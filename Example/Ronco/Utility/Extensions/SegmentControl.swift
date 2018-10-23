//
//  SegmentControl.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

extension UISegmentedControl {
    
    func removeBorders(selectedColor: UIColor, unselectedColor: UIColor) {
        let unselectedAttributes = [NSAttributedString.Key.foregroundColor : selectedColor,
                                    NSAttributedString.Key.font : UIFont.graphikMediumFont(ofSize: 12)]
        let selectedAttributes = [NSAttributedString.Key.foregroundColor : unselectedColor,
                                  NSAttributedString.Key.font : UIFont.graphikMediumFont(ofSize: 12)]
        
        setTitleTextAttributes(unselectedAttributes, for: .normal)
        setTitleTextAttributes(selectedAttributes, for: .selected)
        setBackgroundImage(UIImage.fromColor(color: UIColor.clear), for: .normal, barMetrics: .default)
        setBackgroundImage(UIImage.fromColor(color: UIColor.clear), for: .selected, barMetrics: .default)
        setDividerImage(UIImage.fromColor(color: UIColor.clear),
                        forLeftSegmentState: .normal,
                        rightSegmentState: .normal,
                        barMetrics: .default)
    }

}
