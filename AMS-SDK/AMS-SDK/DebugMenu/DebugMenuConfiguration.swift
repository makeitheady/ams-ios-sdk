//
//  DebugMenuConfiguration.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import YoshiInternal

/// Yoshi menu configuration.
public struct DebugMenuConfiguration {
    
    /// Flag to enable the date selector.
    var enableDateSelector: Bool
    
    /// Flag to enable the environment switcher.
    var enableEnvironmentSwitcher: Bool
    
    /// Addtional debug menu options.
    var additionalMenuItems: [YoshiGenericMenu]
    
    /// Preferred method to display the Yoshi menu.
    var invocations: [YoshiInvocation]
    
    public init(enableDateSelector: Bool = false,
                enableEnvironmentSwitcher: Bool = false,
                additionalMenuItems: [YoshiGenericMenu] = [],
                invocations: [YoshiInvocation]) {
        
        self.enableDateSelector = enableDateSelector
        self.enableEnvironmentSwitcher = enableEnvironmentSwitcher
        self.additionalMenuItems = additionalMenuItems
        self.invocations = invocations
    }
}
