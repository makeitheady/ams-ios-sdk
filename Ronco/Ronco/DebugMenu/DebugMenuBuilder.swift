//
//  DebugMenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Yoshi

protocol MenuBuilder {
    
    func build(configuration: DebugMenuConfiguration, environmentProvider: EnvironmentProvider, delegate: DebugMenuDelegate?)
}

/// Builds the Yoshi menu.
public final class DebugMenuBuilder: MenuBuilder {

    /// Builds the Yoshi menu with the given parameters.
    ///
    /// - Parameters:
    ///   - configuration: Debug menu configuration to setup the Yoshi menu.
    ///   - environmentProvider: Contains the environments of the application and handles when the environment is switched.
    ///   - delegate: Optional delegate for selecting the date.
    func build(configuration: DebugMenuConfiguration, environmentProvider: EnvironmentProvider, delegate: DebugMenuDelegate?) {
        var menuItems = [YoshiGenericMenu]()

        if configuration.enableDateSelector {
            menuItems.append(DebugMenuBuilder.dateSelectorMenu(delegate: delegate))
        }
        
        if configuration.enableEnvironmentSwitcher {
            menuItems.append(DebugMenuBuilder.environmentMenu(environments: environmentProvider.availableEnvironments,
                                                              delegate: delegate))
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
    
    private static func environmentMenu(environments: [APIEnvironment], delegate: DebugMenuDelegate?) -> YoshiSubmenu {
        let environmentManager = YoshiEnvironmentManager(environments: environments) { (environment) in
            delegate?.didSelect(environment: environment)
        }
        return YoshiEnvironmentMenu(environmentManager: environmentManager)
    }
}
