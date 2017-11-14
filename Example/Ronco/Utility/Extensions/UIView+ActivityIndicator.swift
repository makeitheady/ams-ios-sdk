//
//  UIView+ActivityIndicator.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

private var activityIndicatorHandle: UInt8 = 0

extension UIView {
    
    private var activityIndicator: UIView? {
        get { return objc_getAssociatedObject(self, &activityIndicatorHandle) as? UIView }
        set { objc_setAssociatedObject(self, &activityIndicatorHandle, newValue, .OBJC_ASSOCIATION_RETAIN) }
    }
    
    func showActivityIndicator() {
        guard activityIndicator == nil else {
            return
        }
        
        let activityView = UIActivityIndicatorView(activityIndicatorStyle: .gray)
        activityView.translatesAutoresizingMaskIntoConstraints = false
        activityView.startAnimating()
        addSubview(activityView)
        
        let horizontalCenter = activityView.centerXAnchor.constraint(equalTo: self.centerXAnchor)
        let verticalCenter = activityView.centerYAnchor.constraint(equalTo: self.centerYAnchor)
        
        addConstraints([horizontalCenter, verticalCenter])
        
        
        bringSubview(toFront: activityView)
        activityIndicator = activityView
        
    }
    
    func hideActivityIndicator() {
        activityIndicator?.removeFromSuperview()
        activityIndicator = nil
    }
}
