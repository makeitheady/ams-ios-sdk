//
//  DebugMenu.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import YoshiInternal

protocol DebugMenu {
    
    func setupMenu(menuItems: [YoshiGenericMenu], invocations: [YoshiInvocation])
}
