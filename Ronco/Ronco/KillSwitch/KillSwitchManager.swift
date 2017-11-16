//
//  KillSwitchManager.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import UIKit
import Bellerophon
import Alamofire

/// Manages kill switch interactions within the SDK
public final class KillSwitchManager {

    fileprivate let bellerophonManager: BellerophonManager
    fileprivate var errorHandler: ErrorClosure?
    fileprivate var endpoint: String?
    fileprivate var delegate: KillSwitchManagerDelegate?

    /// KillSwitchManager manages all kill switch related activity.
    /// If the default kill switch view does not suffice, call `update(killSwitchViewable)` with a provided UIView
    /// - Parameters:
    ///   - window: `UIWindow` to render kill switch view when necessary
    ///   - delegate: `KillSwitchManagerDelegate` to triggered Kill Switch related call backs
    ///   - killSwitchViewConfiguration: `KillSwitchViewConfiguration` containing kill switch view information
    init(window: UIWindow, delegate: KillSwitchManagerDelegate?, killSwitchViewConfiguration: KillSwitchViewConfiguration) {
        bellerophonManager = BellerophonManager(window: window)
        bellerophonManager.delegate = self
        self.delegate = delegate

        switch killSwitchViewConfiguration {
        case .customView(let view):
            bellerophonManager.killSwitchView = view
        case .viewModel(let viewModel):
            bellerophonManager.killSwitchView = DefaultKillSwitchView(viewModel: viewModel)
        }
    }

    /// Update Kill Switch view to present once kill switch is triggered
    /// - Note: Default Kill Switch View is provided by SDK
    /// - Parameter killSwitchView: UIView to display
    func update<T: UIView & KillSwitchManipulator>(killSwitchView: T) {
        bellerophonManager.killSwitchView = killSwitchView
    }

    func checkAppStatus(endpoint: String, errorHandler: ErrorClosure? = nil) {
        self.errorHandler = errorHandler
        self.endpoint = endpoint
        bellerophonManager.checkAppStatus()
    }

}

// MARK: - BellerophonManagerDelegate
extension KillSwitchManager: BellerophonManagerDelegate {

    public func shouldForceUpdate() {
        // TODO: Display Default force update UI
        // https://www.pivotaltracker.com/story/show/152828501
    }

    // Bellerophon uses `receivedError` to propogate errors so an `errorHandler` is required to keep the SDK API clean
    public func receivedError(error: NSError) {
        errorHandler?(error)
    }

    public func bellerophonStatus(_ manager: BellerophonManager, completion: @escaping (BellerophonObservable?, NSError?) -> ()) {
        guard let endpoint = endpoint else {
            completion(nil, CustomError.error(message: "endpoint not set for Kill Switch") as NSError)
            return
        }

        Ronco.networkProvider.load(endpoint: endpoint, method: .get, parameters: [:], headers: nil, completion: { (result: Result<KillSwitch>) in
            guard let killSwitchView = self.bellerophonManager.killSwitchView as? KillSwitchManipulator else {
                let error = CustomError.error(message: "sdk.ams.killSwitchManager KillSwitchView not set in bellerophonManager") as NSError
                completion(nil, error)
                return
            }
            
            switch result {
            case .success(let killSwitch):
                killSwitchView.update(text: killSwitch.userMessage())
                completion(killSwitch, nil)
            case .failure(let error):
                completion(nil, error as NSError)
            }
        })
    }

    public func bellerophonWillEngage(_ manager: BellerophonManager) {
        delegate?.killSwitchViewWillAppear(view: manager.killSwitchView)
    }

    public func bellerophonWillDisengage(_ manager: BellerophonManager) {
        delegate?.killSwitchViewWillDisappear(view: manager.killSwitchView)
    }

}


