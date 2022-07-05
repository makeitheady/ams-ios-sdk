//
//  KillSwitchManagerDelegate.swift
//  Ronco
//
//  Created by Satinder Singh on 11/30/17.
//

import BellerophonInternal

/// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
public protocol KillSwitchManagerDelegate: class {

    /**
     The app is notified that a force update should occur. An alert should be displayed to redirect to the App Store.
     */
    func shouldForceUpdate()

    /**
     The app is notified that a kill switch should occur.
     */
    func shouldKillSwitch()

    /**
     Indicates that Bellerophon is about to appear on the screen.

     - parameter manager: The Bellerophon manager.
     - parameter event: BellerophonEvent that will engage
     */
    func bellerophonWillEngage(_ manager: BellerophonManager, event: BellerophonEvent)

    /**
     Indicates that Bellerophon is about to disappear from the screen.

     - parameter manager: The Bellerophon manager.
     - parameter event: BellerophonEvent that will disengage
     */
    func bellerophonWillDisengage(_ manager: BellerophonManager, event: BellerophonEvent)

}

// MARK: - Optional
extension KillSwitchManagerDelegate {
    func shouldForceUpdate() {}
    func shouldKillSwitch() {}
    func bellerophonWillEngage(_ manager: BellerophonManager, event: BellerophonEvent) {}
    func bellerophonWillDisengage(_ manager: BellerophonManager, event: BellerophonEvent) {}
}
