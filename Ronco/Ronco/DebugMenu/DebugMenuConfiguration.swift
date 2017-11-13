//
//  DebugMenuConfiguration.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/13/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

public struct DebugMenuConfiguration {
    var enableDateSelector: Bool
    var enableEnvironmentSwitcher: Bool
    var additionalMenuItems: [YoshiGenericMenu]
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
