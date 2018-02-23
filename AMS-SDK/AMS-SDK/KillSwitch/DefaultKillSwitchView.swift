//
//  DefaultKillSwitchView.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit

/// Default Kill Switch View to display
public final class DefaultKillSwitchView: UIView {

    fileprivate let label = UILabel()
    fileprivate let viewModel: KillSwitchViewModel

    /// Initalizer
    ///
    /// - Parameter viewModel: `KillSwitchViewModel` to drive UI
    public init(viewModel: KillSwitchViewModel) {
        self.viewModel = viewModel
        super.init(frame: .zero)
        commonInit()
    }

    public required init?(coder aDecoder: NSCoder) {
        viewModel = .defaultViewModel()
        super.init(coder: aDecoder)
        commonInit()
    }

    fileprivate func commonInit() {
        backgroundColor = viewModel.backgroundColor
        setupLabel()
        setupImageView()
    }

    fileprivate func setupImageView() {
        let imageView = UIImageView()
        addSubview(imageView)
        imageView.image = viewModel.image
        imageView.contentMode = .center
        imageView.snap(centerX: 0, centerY: -40)
    }

    fileprivate func setupLabel() {
        addSubview(label)
        label.numberOfLines = 0
        label.snap(leading: 40, trailing: 40, centerY: 20)
    }

    public static func defaultKillSwitchView() -> DefaultKillSwitchView {
        return DefaultKillSwitchView(viewModel: KillSwitchViewModel.defaultViewModel())
    }
}
// MARK: - KillSwitchManipulator
extension DefaultKillSwitchView: KillSwitchManipulator {

    public func update(text: String) {
        label.attributedText = NSAttributedString(string: text, attributes: viewModel.labelAttributes)
    }

}

