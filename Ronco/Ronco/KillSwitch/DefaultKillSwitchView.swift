//
//  DefaultKillSwitchView.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit

/// Default Kill Switch View to display
final class DefaultKillSwitchView: UIView {

    fileprivate let label = UILabel()

    init() {
        super.init(frame: .zero)
        backgroundColor = .green
        setupLabel()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    fileprivate func setupLabel() {
        addSubview(label)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.leadingAnchor.constraint(equalTo: layoutMarginsGuide.leadingAnchor).isActive = true
        label.trailingAnchor.constraint(equalTo: layoutMarginsGuide.trailingAnchor).isActive = true
        label.centerYAnchor.constraint(equalTo: layoutMarginsGuide.centerYAnchor).isActive = true
        label.text = "Kill Switch"
    }

}
// MARK: - KillSwitchManipulator
extension DefaultKillSwitchView: KillSwitchManipulator {

    func update(text: String) {
        label.text = text
    }

}

