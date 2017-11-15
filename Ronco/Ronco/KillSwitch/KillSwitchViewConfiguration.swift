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
    case viewModel(KillSwitchViewModel)

    /// Displays custom UIView
    case customView(UIView & KillSwitchManipulator)

}
