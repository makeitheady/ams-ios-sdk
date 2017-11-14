//
//  DebugMenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

/// Builds the Yoshi menu.
public final class DebugMenuBuilder {

    /// Builds the Yoshi menu with the given parameters.
    ///
    /// - Parameters:
    ///   - configuration: Debug menu configuration to setup the Yoshi menu.
    ///   - delegate: Optional delegate for selecting the date.
    static func build(configuration: DebugMenuConfiguration, delegate: DebugMenuDelegate?) {
        var menuItems = [YoshiGenericMenu]()

        if configuration.enableDateSelector {
            menuItems.append(DebugMenuBuilder.dateSelectorMenu(delegate: delegate))
        }
        
        menuItems += configuration.additionalMenuItems
        
        Yoshi.setupDebugMenu(menuItems, invocations: configuration.invocations)
    }
}

extension DebugMenuBuilder {
    
    private static func dateSelectorMenu(delegate: DebugMenuDelegate?) -> YoshiDateSelectorMenu {
        return DateSelectorMenu(title: "Environment Date",
                                subtitle: nil,
                                didUpdateDate: { (dateSelected) in
                                    delegate?.didSelect(date: dateSelected)
        })
    }
}
