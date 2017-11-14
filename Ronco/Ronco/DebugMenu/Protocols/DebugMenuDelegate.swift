//
//  DebugMenuDelegate.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

/// Protocol for the debug menu.
protocol DebugMenuDelegate: class {
    
    /// Called when the date is selected.
    ///
    /// - Parameter date: Date selected by the user.
    func didSelect(date: Date)
}
