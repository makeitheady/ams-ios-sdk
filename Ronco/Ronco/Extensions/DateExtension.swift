//
//  DateExtension.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation
import CryptoSwift

extension Date {
    
    /// SHA1 hash and formatted date.
    ///
    /// - Parameter secret: AMS secret to hash date with.
    /// - Returns: Formatted date and hashed date.
    func sha1HashForDate(secret: String) -> (date: String, hash: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        let formattedDate = formatter.string(from: self)
        let secretDate = formattedDate + secret
        let hash = secretDate.sha1()
        
        return (formattedDate, hash)
    }
}
