//
//  Category.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/13/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

/**
 *  Category model
 */
internal struct Category: Codable {
    let images: [Image]
    let navigation: String
    let text: String
}
