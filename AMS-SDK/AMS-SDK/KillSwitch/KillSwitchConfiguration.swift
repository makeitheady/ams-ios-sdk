//
//  KillSwitchConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

import UIKit

/// Kill Switch configuration.
public struct KillSwitchConfiguration {

    /// UIWindow to reference for kill switch
    let window: UIWindow
    
    let windowScene: UIWindowScene

    /// Configures Kill Switch View
    let killSwitchViewConfiguration: KillSwitchViewConfiguration

    let forceUpdateViewConfiguration: KillSwitchViewConfiguration
    
    /// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
    weak var delegate: KillSwitchManagerDelegate?

    /// Initalizer
    ///
    /// - Parameters:
    ///   - window: UIWindow to reference for kill switch
    ///   - killSwitchViewConfiguration: Configures Kill Switch View. If nil, default kill switch shown
    ///   - delegate: `KillSwitchManagerDelegate` to trigger Kill Switch related call backs
    public init(window: UIWindow,
                windowScene: UIWindowScene,
                killSwitchViewConfiguration: KillSwitchViewConfiguration? = nil,
                forceUpdateViewConfiguration: KillSwitchViewConfiguration? = nil,
                delegate: KillSwitchManagerDelegate?) {
        self.window = window
        self.windowScene = windowScene
        self.killSwitchViewConfiguration = killSwitchViewConfiguration ?? .viewModel(.defaultKillSwitchView())
        self.forceUpdateViewConfiguration = forceUpdateViewConfiguration ?? .viewModel(.defaultKillSwitchView())
        self.delegate = delegate
    }
    
}
