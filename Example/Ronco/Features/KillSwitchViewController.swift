//
//  KillSwitchViewController.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/12/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

/// Killswitch view controller
final class KillSwitchViewController: UIViewController {
    
    /// Current state
    var appState: AppState?

    @IBOutlet private weak var actionButton: UIButton!
    @IBOutlet private weak var titleLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard let state = appState else {
            fatalError()
        }
        
        switch state {
            case .NeedsUpdate(let message, _):
                setupForcedUpdate(title: message)
            case .Inactive(let message, _):
                setupKillSwitch(title: message)
            default:
                setupKillSwitch(title: "")
        }
    }

    @IBAction private func actionButtonPressed(sender: AnyObject) {
        
    }
    
    private func setupForcedUpdate(title: String) {
        actionButton.isHidden = false
        titleLabel.text = title
    }
    
    private func setupKillSwitch(title: String) {
        actionButton.isHidden = true
        titleLabel.text = title
    }
}
