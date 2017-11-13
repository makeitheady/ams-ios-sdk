//
//  StringExtension.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

extension String {
    
    func sha1() -> String {
        let data = self.data(using: String.Encoding.utf8)!
        let sha1Data = data.sha1()
        return String(data: sha1Data, encoding: .utf8) ?? ""
    }
}
