//
//  ViewController+Storyboard.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/12/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

extension UIViewController {
    
    static var storyboardIdentifier: String {
        return String(describing: self)
    }
    
    static var parentStoryboard: UIStoryboard {
        return UIStoryboard(storyboard: .Main)
    }
    
}


extension UIStoryboard {
    
    enum StoryBoard: String {
        case Main
    }
    
    convenience init(storyboard: StoryBoard, bundle: Bundle? = nil) {
        self.init(name: storyboard.rawValue, bundle: bundle)
    }
    
    func instantiateViewController<T: UIViewController>() -> T {
        guard let controller = self.instantiateViewController(withIdentifier: T.storyboardIdentifier) as? T else {
            fatalError("FAiled to instantiate view controller")
        }
        
        return controller
    }
}
