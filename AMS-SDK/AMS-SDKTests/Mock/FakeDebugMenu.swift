//
//  FakeDebugMenu.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import YoshiInternal
@testable import Ronco

final class FakeDebugMenu: DebugMenu {
    
    var setupMenuWasCalled = false
    var menuItems = [YoshiGenericMenu]()
    var invocations = [YoshiInvocation]()
    
    func setupMenu(menuItems: [YoshiGenericMenu], invocations: [YoshiInvocation]) {
        setupMenuWasCalled = true
        self.menuItems = menuItems
        self.invocations = invocations
    }
}
