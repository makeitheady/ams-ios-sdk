//
//  StringExtension.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation
import CryptoSwift

extension String {
    
    /// SHA1 Encryption.
    ///
    /// - Returns: Hex string of the input data.
    func sha1() -> String {
        let data = self.data(using: String.Encoding.utf8)!
        return data.sha1().toHexString()
    }
}
