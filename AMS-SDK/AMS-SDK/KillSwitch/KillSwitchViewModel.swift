//
//  KillSwitchViewConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

/// View Model for Kill Switch View (assumes default kill switch view will be used)
public struct KillSwitchViewModel {

    /// UIColor to display for background
    let backgroundColor: UIColor

    /// UIImage to display
    let image: UIImage

    /// Attributes to apply for label
    let labelAttributes: [NSAttributedString.Key: Any]

    /// Initalizer
    ///
    /// - Parameters:
    ///   - backgroundColor: UIColor to display for background
    ///   - image: UIImage to display
    ///   - labelAttributes: Attributes to apply for label
    ///   - forceUpdateViewModel: Specifies how button should be configured for force update.
    ///                           If this value is nil, the button will not be shown
    public init(backgroundColor: UIColor,
                image: UIImage,
                labelAttributes: [NSAttributedString.Key: Any]) {
        self.backgroundColor = backgroundColor
        self.image = image
        self.labelAttributes = labelAttributes
    }

    /// Default Configuration for Kill Switch View (does not show force update button)
    ///
    /// - Returns: KillSwitchViewConfiguration
    public static func defaultViewModel() -> KillSwitchViewModel {
        guard let font = UIFont(name: "HelveticaNeue", size: 14) else {
            fatalError("sdk.ams.killSwitchViewConfiguration. Unable to create font")
        }
        guard let emojiImage = "🤔".convertToImage(size: CGSize(width: 50, height: 50)) else {
            fatalError("sdk.ams.killSwitchViewConfiguration. Unable to create image")
        }
        let attributes: [NSAttributedString.Key : Any] = [.font: font, .foregroundColor: UIColor.white]
        return KillSwitchViewModel(backgroundColor: .clear, image: emojiImage, labelAttributes: attributes)
    }

}
