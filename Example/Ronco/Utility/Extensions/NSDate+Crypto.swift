//
//  NSDate+Crypto.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/14/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

private let kAMSSecret = "5787f3c473c2985438d0d4687085c4403c2d1cbe"

extension Date {
    
    func sha1HashForDate() -> (date: String, hash: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        let formattedDate = formatter.string(from: self)
        let secretDate = formattedDate + kAMSSecret
        let hash = secretDate.sha1()
        
        return (formattedDate, hash)
    }
}
