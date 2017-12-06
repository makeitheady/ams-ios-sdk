//
//  DebugMenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

/// Builds the Yoshi menu.
public final class DebugMenuBuilder: MenuBuilder {

    private var debugMenu: DebugMenu
    
    init(debugMenu: DebugMenu = YoshiDebugMenu()) {
        self.debugMenu = debugMenu
    }
    
    func build<T: AmsAPIEnvironment>(configuration: DebugMenuConfiguration,
                                     environmentProvider: EnvironmentProvider<T>,
                                     delegate: DebugMenuDelegate?) {
        
        var menuItems = [YoshiGenericMenu]()

        if configuration.enableDateSelector {
            menuItems.append(DebugMenuBuilder.dateSelectorMenu(delegate: delegate))
        }
        
        if configuration.enableEnvironmentSwitcher {
            menuItems.append(YoshiEnvironmentMenu(environmentManager: environmentProvider.environmentManager))
        }
        
        menuItems += configuration.additionalMenuItems
        debugMenu.setupMenu(menuItems: menuItems, invocations: configuration.invocations)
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
