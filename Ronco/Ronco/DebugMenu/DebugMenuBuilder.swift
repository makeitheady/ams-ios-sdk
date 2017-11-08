//
//  DebugMenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

public final class DebugMenuBuilder {
    
    var menuItems = [YoshiGenericMenu]()
    
    init(configuration: DebugMenuConfiguration) {
        
        if configuration.enableDateSelector {
            menuItems.append(dateSelectorMenu())
        }
        menuItems += configuration.additionalMenuItems
        
        Yoshi.setupDebugMenu(menuItems)
    }
}

extension DebugMenuBuilder {
    
    private func dateSelectorMenu() -> YoshiDateSelectorMenu {
        return DateSelectorMenu(title: "Environment Date",
                                subtitle: nil,
                                didUpdateDate: { (dateSelected) in
                                    // TODO: Handle Date Update
        })
    }
}
