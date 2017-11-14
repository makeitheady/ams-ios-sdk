//
//  Content.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/13/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

struct Content: Codable{
    let categories: [Category]
    let features: [Feature]
    let settings: [Setting]
}
