//
//  ButtonConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/16/17.
//

import UIKit

/// ViewModel for Button
public struct ButtonViewModel {

    /// Background Color for Button
    let backgroundColor: UIColor

    /// Attributed Text for button
    let attributedText: NSAttributedString

    /// Tap Handler to trigger whenever button is tapped
    var tappedForceUpdateButton: VoidClosure?

    /// Initalizer
    ///
    /// - Parameters:
    ///   - backgroundColor: UIColor for background
    ///   - attributedText: NSAttributedString to apply on button
    ///   - tappedForceUpdateButton: closure to trigger when button is tapped
    public init(backgroundColor: UIColor, attributedText: NSAttributedString, tappedForceUpdateButton: VoidClosure?) {
        self.backgroundColor = backgroundColor
        self.attributedText = attributedText
        self.tappedForceUpdateButton = tappedForceUpdateButton
    }

}
