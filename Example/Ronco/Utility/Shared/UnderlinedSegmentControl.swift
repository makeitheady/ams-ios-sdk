//
//  UnderlinedSegmentControl.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

final class UnderliningSegmentedControl: UISegmentedControl {
    
    /// Determines if the element should animate its selection changed by default or not.
    var animateSelectionChange = true
    
    private var selectedItemView = UIView()
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        drawSelectedLineUnderSegmentAtIndex(index: selectedSegmentIndex, animated: animateSelectionChange)
    }
    
    func setSelectedIndex(index: Int, animated: Bool) {
        selectedSegmentIndex = index
        drawSelectedLineUnderSegmentAtIndex(index: index, animated: animated)
    }
    
    private func drawSelectedLineUnderSegmentAtIndex(index: Int, animated: Bool) {
        if selectedItemView.superview == nil {
            addSubview(selectedItemView)
            
            selectedItemView.backgroundColor = UIColor.amsSegmentedControlSelectedColor()
        }
        
        let itemFullWidth = frame.width / CGFloat(numberOfSegments)
        let itemOffset = itemFullWidth * CGFloat(index)
        let textWidth = widthOfItemAtIndex(index: index)
        
        let itemFrame = CGRect(x: itemOffset + ((itemFullWidth - textWidth) / 2.0), y: frame.height - 1.0, width: textWidth, height: 3.0)
        let animations = {
            self.selectedItemView.frame = itemFrame
        }
        
        if animated {
            UIView.animate(withDuration: 0.2, animations: animations)
        } else {
            animations()
        }
    }
    
    private func widthOfItemAtIndex(index: Int) -> CGFloat {
        let title = titleForSegment(at: index)
        let sizingLabel = UILabel()
        
        let attributes = titleTextAttributes(for: .selected) as [NSAttributedString.Key: AnyObject]?
        
        sizingLabel.font = attributes?[NSAttributedString.Key.font] as? UIFont
        sizingLabel.text = title
        sizingLabel.sizeToFit()
        
        return sizingLabel.frame.width
    }
    
}
