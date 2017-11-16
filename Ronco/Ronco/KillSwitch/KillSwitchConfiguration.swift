//
//  KillSwitchConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

/// Kill Switch configuration.
public struct KillSwitchConfiguration {

    /// UIWindow to reference for kill switch
    let window: UIWindow

    /// Configures Kill Switch View
    let killSwitchViewConfiguration: KillSwitchViewConfiguration
    
    let endpoint: KillSwitchEndpoint

    /// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
    weak var delegate: KillSwitchManagerDelegate?

    /// Initalizer
    ///
    /// - Parameters:
    ///   - window: UIWindow to reference for kill switch
    ///   - killSwitchViewConfiguration: Configures Kill Switch View. If nil, default kill switch shown
    ///   - delegate: `KillSwitchManagerDelegate` to trigger Kill Switch related call backs
    public init(window: UIWindow,
                endpoint: KillSwitchEndpoint,
                killSwitchViewConfiguration: KillSwitchViewConfiguration? = nil,
                delegate: KillSwitchManagerDelegate?) {
        self.window = window
        self.endpoint = endpoint
        self.killSwitchViewConfiguration = killSwitchViewConfiguration ?? .viewModel(.defaultViewModel())
        self.delegate = delegate
    }
    
}
