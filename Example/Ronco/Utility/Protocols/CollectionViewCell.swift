    //
//  CollectionViewCell.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

    
internal protocol CollectionViewCell {
 
    static var reuseIdentifier: String { get }
}
    
extension CollectionViewCell {
 
    static var reuseIdentifier: String {
        return String(describing: self)
    }
}
