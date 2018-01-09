//
//  AnchorProvider.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

/// Protocol that `UIView` and `UILayoutGuide` will conform to.
/// Takes into account `safeAreaLayoutGuide` based on current OS
/// Used in `UIView+Programmatic` to create a cleaner API
protocol AnchorProvider {

    /// Leading Anchor
    var leadingAnchor: NSLayoutXAxisAnchor { get }

    /// Trailing Anchor
    var trailingAnchor: NSLayoutXAxisAnchor { get }

    /// Left Anchor
    var leftAnchor: NSLayoutXAxisAnchor { get }

    /// Right Anchor
    var rightAnchor: NSLayoutXAxisAnchor { get }

    /// Top Anchor
    var topAnchor: NSLayoutYAxisAnchor { get }

    /// Bottom Anchor
    var bottomAnchor: NSLayoutYAxisAnchor { get }

    /// Width Anchor
    var widthAnchor: NSLayoutDimension { get }

    /// Height Anchor
    var heightAnchor: NSLayoutDimension { get }

    /// Center X Anchor
    var centerXAnchor: NSLayoutXAxisAnchor { get }

    /// Center Y Anchor
    var centerYAnchor: NSLayoutYAxisAnchor { get }
}

// MARK: - View Extension
extension UIView: AnchorProvider {

    /// Since iOS 11 encourages `safeAreaLayoutGuide` but previous OS versions do not support this,
    /// this ensures caller uses appropriate anchors by taking into account OS.
    /// - Parameters:
    ///   - view: View to return or its `safeAreaLayoutGuide` if possible
    var os_anchors: AnchorProvider {
        if #available(iOS 11.0, tvOS 11.0, *) {
            return safeAreaLayoutGuide
        } else {
            return self
        }
    }

}

// MARK: - LayoutGuide Extension
extension UILayoutGuide: AnchorProvider { }
