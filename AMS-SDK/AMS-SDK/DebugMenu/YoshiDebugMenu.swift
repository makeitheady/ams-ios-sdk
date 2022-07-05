//
//  YoshiDebugMenu.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import YoshiInternal

final class YoshiDebugMenu: DebugMenu {
    
    func setupMenu(menuItems: [YoshiGenericMenu], invocations: [YoshiInvocation]) {
        Yoshi.setupDebugMenu(menuItems, invocations: invocations)
    }
}
