//
//  FakeKillSwitchView.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import UIKit

@testable import Ronco
final class FakeKillSwitchView: UIView, KillSwitchManipulator {
    
    var updateWasCalled = false
    
    func update(text: String) {
        updateWasCalled = true
    }
}
