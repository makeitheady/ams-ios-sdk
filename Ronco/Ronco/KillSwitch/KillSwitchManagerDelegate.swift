//
//  KillSwitchManagerDelegate.swift
//  Ronco
//
//  Created by Satinder Singh on 11/15/17.
//

/// `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
public protocol KillSwitchManagerDelegate: class {

    /// Triggered whenever kill switch view will appear
    ///
    /// - Parameter view: UIView that will be displayed
    func killSwitchViewWillAppear(view: UIView)

    /// Triggered whenever kill switch view will disappear
    ///
    /// - Parameter view: UIView that will disappear
    func killSwitchViewWillDisappear(view: UIView)
    
}
