//
//  Image.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/13/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal enum Usage: String, Codable {
    case small
}

internal struct Image: Codable {
    
    let url: String
    let usage: Usage
}
