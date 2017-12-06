//
//  KillSwitchManager.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit
import Bellerophon

/// Manages display of kill-switch view.
public protocol KillSwitchManager {
    
    /// Whether the kill-switch is currently displaying.
    var isDisplaying: Bool { get }
    
    func killSwitch(responseData: Data) -> BellerophonObservable?
    
    func updateDisplay(status: BellerophonObservable)
    
    /// Dismisses kill-switch.
    /// Does nothing if kill-switch is not being displayed.
    func dismissKillSwitch()
    
    /// Asynchronously checks app status by hitting the app status endpoint.
    /// If the kill switch is enabled via API response, then kill switch view will be displayed.
    /// Note: - Only call this method if kill switch is enabled
    func checkAppStatus(errorHandler: ErrorClosure?)
}
