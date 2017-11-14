//
//  SegueIdentifiable.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/6/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol SegueIdentifiable {
    
    static var segueIdentifier: String { get }
    
}

extension SegueIdentifiable {
    
    static var segueIdentifier: String {
        return String(describing: self)
    }
    
}
