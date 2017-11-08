//
//  DebugMenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

public struct DebugMenuConfiguration {
    var enableDateSelector: Bool
    var enableEnvironmentSwitcher: Bool
    var additionalMenuItems: [YoshiGenericMenu]
    
    public init(enableDateSelector: Bool = false,
                enableEnvironmentSwitcher: Bool = false,
                additionalMenuItems: [YoshiGenericMenu] = []) {
        
        self.enableDateSelector = enableDateSelector
        self.enableEnvironmentSwitcher = enableEnvironmentSwitcher
        self.additionalMenuItems = additionalMenuItems
    }
}

public final class DebugMenuBuilder {

    static func build(configuration: DebugMenuConfiguration) {
        var menuItems = [YoshiGenericMenu]()

        if configuration.enableDateSelector {
            menuItems.append(DebugMenuBuilder.dateSelectorMenu())
        }
        
        menuItems += configuration.additionalMenuItems
        
        Yoshi.setupDebugMenu(menuItems)
    }
}

extension DebugMenuBuilder {
    
    private static func dateSelectorMenu() -> YoshiDateSelectorMenu {
        return DateSelectorMenu(title: "Environment Date",
                                subtitle: nil,
                                didUpdateDate: { (dateSelected) in
                                    // TODO: Handle Date Update
        })
    }
}
