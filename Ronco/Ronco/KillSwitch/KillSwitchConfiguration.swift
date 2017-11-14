//
//  KillSwitchConfiguration.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

/// Yoshi menu configuration.
public struct KillSwitchConfiguration {

    /// UIWindow to reference for kill switch
    let window: UIWindow

    /// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
    weak var delegate: KillSwitchManagerDelegate?

    /// Initalizer
    ///
    /// - Parameter window: UIWindow to reference for kill switch
    /// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
    public init(window: UIWindow, delegate: KillSwitchManagerDelegate?) {
        self.window = window
        self.delegate = delegate
    }
    
}

