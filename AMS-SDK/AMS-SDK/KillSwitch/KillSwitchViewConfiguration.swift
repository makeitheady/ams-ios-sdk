//
//  KillSwitchViewConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

/// Configures Kill Switch View
public enum KillSwitchViewConfiguration {

    /// Displays default kill switch view with information from view model
    case viewModel(DefaultKillSwitchView)

    /// Displays custom UIView
    case customView(UIView & KillSwitchManipulator)

    /// View to present for bellerophon
    ///
    /// - Returns: UIView to display
    func viewToPresent() -> UIView {
        switch self {
        case .viewModel(let view):
            return view
        case .customView(let view):
            return view
        }
    }

}
