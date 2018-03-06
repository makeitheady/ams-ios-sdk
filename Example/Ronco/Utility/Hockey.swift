//
//  Hockey.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/11/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Keys
import HockeySDK

/**
 *  Hockey build deployer
 */
internal struct Hockey: BuildDeployer {
    
    func run() {
        let keys = RoncoKeys()
        BITHockeyManager.shared().configure(withIdentifier: keys.hockeyAppID())
        BITHockeyManager.shared().start()
        BITHockeyManager.shared().authenticator.authenticateInstallation()
    }
    
}
