//
//  UIImageView+Emoji.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

extension String {

    /// Converts string into UIImage with provided size
    /// - Reference: https://stackoverflow.com/questions/38809425/convert-apple-emoji-string-to-uiimage
    ///
    /// - size: CGSize to display string
    /// - imageColor: UIColor to set as background color for generated image
    /// - Returns: UIImage with emoji
    func convertToImage(size: CGSize, imageColor: UIColor = .clear) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        imageColor.set()
        let rect = CGRect(origin: CGPoint(), size: size)
        UIRectFill(CGRect(origin: CGPoint(), size: size))
        (self as NSString).draw(in: rect, withAttributes: [.font: UIFont.systemFont(ofSize: 40)])
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }

}
