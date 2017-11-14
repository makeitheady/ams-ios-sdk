//
//  TableViewCell.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol TableViewCell {
    
    static var reuseIdentifier: String { get }
}

extension TableViewCell {
    
    static var reuseIdentifier: String {
        return String(describing: self)
    }
}
