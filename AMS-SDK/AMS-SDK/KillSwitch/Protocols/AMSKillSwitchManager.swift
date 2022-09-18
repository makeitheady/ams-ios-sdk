//
//  AMSKillSwitchManager.swift
//  Ronco
//
//  Created by Jonathan Samudio on 12/6/17.
//

import Foundation
import BellerophonInternal
import Alamofire

/// Manages kill switch interactions within the SDK
public final class AMSKillSwitchManager {
    
    fileprivate lazy var bellerophonManager: BellerophonManager = {
        let config = BellerophonConfig(window: killSwitchConfiguration.window,
                                       killSwitchView: killSwitchConfiguration.killSwitchViewConfiguration.viewToPresent(),
                                       forceUpdateView: killSwitchConfiguration.forceUpdateViewConfiguration.viewToPresent(), windowScene: killSwitchConfiguration.windowScene,
                                       delegate: self)
        return BellerophonManager(config: config)
    }()
    
    fileprivate var currentEnvironment: AmsAPIEnvironment
    fileprivate let killSwitchConfiguration: KillSwitchConfiguration
    fileprivate var errorHandler: ErrorClosure?
    
    fileprivate var permittedUserAgents: [String] = []
    
    /// KillSwitchManager manages all kill switch related activity.
    /// If the default kill switch view does not suffice, call `update(killSwitchViewable)` with a provided UIView
    /// - Parameters:
    ///   - killSwitchConfiguration: `KillSwitchConfiguration` containing all the settings required to set up kill switch manager
    init(killSwitchConfiguration: KillSwitchConfiguration, currentEnvironment: AmsAPIEnvironment) {
        self.killSwitchConfiguration = killSwitchConfiguration
        self.currentEnvironment = currentEnvironment
    }
    
}

// MARK: - KillSwitchManager
extension AMSKillSwitchManager: KillSwitchManager {
    
    public var isDisplaying: Bool {
        return bellerophonManager.isDisplaying
    }
    
    public func parseKillSwitchResponse(responseData: Data?) -> BellerophonObservable? {
        guard let responseData = responseData, !isDisplaying else {
            return nil
        }
        
        let result: Result<KillSwitch, Error> = responseData.deserialize()
        return try? result.get()
    }
    
    public func updateDisplay(status: BellerophonObservable) {
        bellerophonManager.updateDisplay(status)
    }
    
    public func dismissKillSwitch() {
        bellerophonManager.dismissKillSwitchIfNeeded()
    }
    
    public func checkAppStatus(userAgents: [String],
                               errorHandler: ErrorClosure? = nil) {
        self.errorHandler = errorHandler
        self.permittedUserAgents = userAgents
        bellerophonManager.checkAppStatus()
    }
}

// MARK: - BellerophonManagerDelegate
extension AMSKillSwitchManager: BellerophonManagerDelegate {
    
    public func bellerophonStatus(_ manager: BellerophonManager, completion: @escaping (BellerophonObservable?, Error?) -> ()) {
        guard let endpoint = KillSwitchEndpoint(path: currentEnvironment.killSwitchPath) else {
            return
        }
        
        AmsSDK.network?.request(endpoint: endpoint) { (result: Result<KillSwitch, Error>) in
            guard let view = self.viewToPresent(killSwitch: try? result.get()) else {
                let error = CustomError.error(message: "sdk.ams.killSwitchManager KillSwitchView not set in bellerophonManager") as NSError
                completion(nil, error)
                return
            }
            
            switch result {
            case .success(let killSwitch):
                    if let userAgents = killSwitch.userAgentWhiteList,
                       self.permittedUserAgents.contains(where: { userAgents.contains($0) }) {
                        completion(nil, nil)
                    } else {
                        view.update(text: killSwitch.userMessage())
                        completion(killSwitch, nil)
                    }
            case .failure(let error):
                completion(nil, error as NSError)
            }
        }
    }
    
    // Bellerophon uses `receivedError` to propogate errors so an `errorHandler` is required to keep the SDK API clean
    public func receivedError(error: Error) {
        errorHandler?(error)
    }
    
    public func shouldForceUpdate() {
        killSwitchConfiguration.delegate?.shouldForceUpdate()
    }
    
    public func shouldKillSwitch() {
        killSwitchConfiguration.delegate?.shouldKillSwitch()
    }
    
    public func bellerophonWillEngage(_ manager: BellerophonManager, event: BellerophonEvent) {
        killSwitchConfiguration.delegate?.bellerophonWillEngage(manager, event: event)
    }
    
    public func bellerophonWillDisengage(_ manager: BellerophonManager, event: BellerophonEvent) {
        killSwitchConfiguration.delegate?.bellerophonWillDisengage(manager, event: event)
    }
    
}

// MARK: - EnvironmentProviderDelegate
extension AMSKillSwitchManager: EnvironmentProviderDelegate {
    
    public func didSelect(environment: AmsAPIEnvironment) {
        currentEnvironment = environment
    }
    
}

private extension AMSKillSwitchManager {

    func viewToPresent(killSwitch: KillSwitch?) -> KillSwitchManipulator? {
        guard let killSwitch = killSwitch else {
            return nil
        }

        if killSwitch.forceUpdate() {
            return killSwitchConfiguration.forceUpdateViewConfiguration.viewToPresent() as? KillSwitchManipulator
        }

        if killSwitch.apiInactive() {
            return killSwitchConfiguration.killSwitchViewConfiguration.viewToPresent() as? KillSwitchManipulator
        }

        return nil
    }
}
