//
//  FeaturePromotion.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/15/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol FeaturePromotion: Codable {
    var images: [Image] { get }
    var navigation: String { get }
    var text: String { get }
}
