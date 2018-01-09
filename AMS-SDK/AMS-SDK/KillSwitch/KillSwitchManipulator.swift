//
//  KillSwitchManipulator.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit

/// Any view that wants to replace the default Kill Switch View within the SDK must conform to this protocol.
public protocol KillSwitchManipulator {

    /// Update text on uiview for kill switch
    ///
    /// - Parameter text: String to update text with
    func update(text: String)

}
