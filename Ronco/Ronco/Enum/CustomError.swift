//
//  CustomError.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

/// Allows custom errors for network calls.
///
/// - error: Error string description.
enum CustomError: Error {
    case error(message: String)
}
