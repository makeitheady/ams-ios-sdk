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
    fileprivate let imageView = UIImageView()
    fileprivate let viewModel: KillSwitchViewModel

    /// Initalizer
    ///
    /// - Parameter viewModel: `KillSwitchViewModel` to drive UI
    init(viewModel: KillSwitchViewModel) {
        self.viewModel = viewModel
        super.init(frame: .zero)
        commonInit()
    }

    required init?(coder aDecoder: NSCoder) {
        viewModel = .defaultViewModel()
        super.init(coder: aDecoder)
        commonInit()
    }

    fileprivate func commonInit() {
        backgroundColor = .black
        setupLabel()
        setupImageView()
    }

    fileprivate func setupImageView() {
        addSubview(imageView)
        imageView.image = viewModel.image
        imageView.contentMode = .center
        imageView.snap(centerX: 0, centerY: -40)
    }

    fileprivate func setupLabel() {
        addSubview(label)
        label.numberOfLines = 0
        label.textColor = .white
        label.textAlignment = .center
        label.snap(leading: 40, trailing: 40, centerY: 20)
    }

}
// MARK: - KillSwitchManipulator
extension DefaultKillSwitchView: KillSwitchManipulator {

    func update(text: String) {
        label.attributedText = NSAttributedString(string: text, attributes: viewModel.labelAttributes)
    }

}

