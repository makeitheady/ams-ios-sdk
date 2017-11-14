//
//  UIImageViewExtension.swift
//  ProlificAMSPrototype
//
//  Created by Jonathan Samudio on 11/7/17.
//  Copyright © 2017 Prolific Interactive. All rights reserved.
//

import UIKit
import AlamofireImage

extension UIImageView {
    
    func setImage(url: URL?, placeholderImage: UIImage? = nil) {
        guard let url = url else {
            return
        }
        af_setImage(withURL: url, placeholderImage: placeholderImage)
    }
}

