//
//  KillSwitchManager.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit
import BellerophonInternal

/// Manages display of kill-switch view.
public protocol KillSwitchManager {
    
    /// Whether the kill-switch is currently displaying.
    var isDisplaying: Bool { get }
    
    /// Parses the response data to kill switch observable.
    ///
    /// - Parameter responseData: response data normally from the api.
    /// - Returns: Observable killswitch value.
    func parseKillSwitchResponse(responseData: Data?) -> BellerophonObservable?
    
    /// Updates the display given the status.
    ///
    /// - Parameter status: Observable that will determine if the kill switch view should be displayed.
    func updateDisplay(status: BellerophonObservable)
    
    /// Dismisses kill-switch.
    /// Does nothing if kill-switch is not being displayed.
    func dismissKillSwitch()
    
    /// Asynchronously checks app status by hitting the app status endpoint.
    /// If the kill switch is enabled via API response, then kill switch view will be displayed.
    /// Note: - Only call this method if kill switch is enabled
    func checkAppStatus(userAgents: [String], errorHandler: ErrorClosure?)
}

extension KillSwitchManager {
    
    public func displayKillSwitchIfNeeded(responseData: Data?) -> Bool {
        if let killSwitch = parseKillSwitchResponse(responseData: responseData) {
            AmsSDK.killSwitchManager?.updateDisplay(status: killSwitch)
            return true
        }
        return false
    }
    
    public func displayKillSwitchIfNeeded(response: Any?) -> Bool {
        guard let response = response else {
            return false
        }
        
        let data = try? JSONSerialization.data(withJSONObject: response, options: [])
        return displayKillSwitchIfNeeded(responseData: data)
    }

}
