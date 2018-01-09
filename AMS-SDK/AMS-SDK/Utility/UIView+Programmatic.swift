//
//  UIView+Programmatic.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

extension UIView {

    /// Snap to view based on argument values.
    /// - Parameters:
    ///   - view: View to to apply constraints with (defaulted to superview if nil)
    ///   - top: Constant to apply to top constraint from topAnchor (if nil, not applied)
    ///   - leading: Constant to apply from leadingAnchor  (if nil, not applied)
    ///   - bottom: Constant to apply from bottomAnchor  (if nil, not applied)
    ///   - trailing: Constant to apply from trailingAnchor  (if nil, not applied)
    ///   - width: Constant to apply from widthAnchor  (if nil, not applied)
    ///   - height: Constant to apply from heightAnchor  (if nil, not applied)
    ///   - centerX: Constant offset to apply from centerXAnchor  (if nil, not applied)
    ///   - centerY: Constant offset to apply from centerXAnchor  (if nil, not applied)
    ///   - priority: UILayoutPriority to apply upon constraint (default required)
    ///   - isActive: Boolean determining if constraint should be activated (default true)
    /// - Note: width and height are not in respect to superview, but always to self.
    /// - Returns: [NSLayoutConstraint] holding all the values associated with constraints
    @discardableResult
    func snap(to view: UIView? = nil, top: CGFloat? = nil, leading: CGFloat? = nil, bottom: CGFloat? = nil,
              trailing: CGFloat? = nil, width: CGFloat? = nil, height: CGFloat? = nil, centerX: CGFloat? = nil,
              centerY: CGFloat? = nil, priority: UILayoutPriority = .required, isActive: Bool = true) -> [NSLayoutConstraint] {
        translatesAutoresizingMaskIntoConstraints = false
        var constraintList = [NSLayoutConstraint]()
        defer {
            constraintList.forEach { $0.priority = priority }
            if isActive {
                NSLayoutConstraint.activate(constraintList)
            }
        }
        if let width = width {
            let constraint = os_anchors.widthAnchor.constraint(equalToConstant: width)
            constraintList.append(constraint)
        }
        if let height = height {
            let constraint = os_anchors.heightAnchor.constraint(equalToConstant: height)
            constraintList.append(constraint)
        }
        guard let view = view ?? superview else {
            return constraintList
        }
        if let top = top {
            let constraint = topAnchor.constraint(equalTo: view.os_anchors.topAnchor, constant: top)
            constraintList.append(constraint)
        }
        if let leading = leading {
            let constraint = leadingAnchor.constraint(equalTo: view.os_anchors.leadingAnchor, constant: leading)
            constraintList.append(constraint)
        }
        if let bottom = bottom {
            let constraint = view.os_anchors.bottomAnchor.constraint(equalTo: bottomAnchor, constant: bottom)
            constraintList.append(constraint)
        }
        if let trailing = trailing {
            let constraint = view.os_anchors.trailingAnchor.constraint(equalTo: trailingAnchor, constant: trailing)
            constraintList.append(constraint)
        }
        if let centerX = centerX {
            let constraint = centerXAnchor.constraint(equalTo: view.os_anchors.centerXAnchor, constant: centerX)
            constraintList.append(constraint)
        }
        if let centerY = centerY {
            let constraint = centerYAnchor.constraint(equalTo: view.os_anchors.centerYAnchor, constant: centerY)
            constraintList.append(constraint)
        }
        return constraintList
    }

}
