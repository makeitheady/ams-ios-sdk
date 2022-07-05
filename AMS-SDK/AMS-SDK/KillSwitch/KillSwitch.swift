//
//  KillSwitch.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import BellerophonInternal

/// Model to consume kill switch response
final class KillSwitch: Codable {

    /// Determines if API is inactive
    let isApiInactive: Bool
    
    /// Should force update.
    let shouldForceUpdate: Bool?

    /// Message to display if api is inactive
    let apiInactiveUserMessage: String?

    /// Retry interval
    let retry: Int

    /// List of users allowed to utilize kill switch
    let userAgentWhiteList: [String]?

    /// Message to display if force update is required
    let forceUpdateUserMessage: String?
    
    /// User message from the api.
    let userDisplayMessage: String?

    /// Minimum version required for app
    let minVersion: String?

    /// List of bad versions
    let badVersions: [String]?

    init(isApiInactive: Bool,
         shouldForceUpdate: Bool?,
         apiInactiveUserMessage: String?,
         retry: Int,
         userAgentWhiteList: [String]?,
         forceUpdateUserMessage: String?,
         userDisplayMessage: String?,
         minVersion: String?,
         badVersions: [String]?) {
        
        self.isApiInactive = isApiInactive
        self.shouldForceUpdate = shouldForceUpdate
        self.apiInactiveUserMessage = apiInactiveUserMessage
        self.retry = retry
        self.userAgentWhiteList = userAgentWhiteList
        self.forceUpdateUserMessage = forceUpdateUserMessage
        self.userDisplayMessage = userDisplayMessage
        self.minVersion = minVersion
        self.badVersions = badVersions
    }

    enum CodingKeys: String, CodingKey {
        case isApiInactive = "apiInactive"
        case shouldForceUpdate = "forceUpdate"
        case apiInactiveUserMessage
        case retry = "retryInterval"
        case userAgentWhiteList
        case forceUpdateUserMessage
        case minVersion
        case badVersions
        case userDisplayMessage = "userMessage"
    }
    
    fileprivate func needsUpdate() -> Bool {
        guard let info = Bundle.main.infoDictionary,
            let version = info["CFBundleShortVersionString"] as? String,
            let minVersion = minVersion,
            let badVersions = badVersions else {
                return false
        }

        return (version.compare(minVersion, options: .numeric) == .orderedAscending) || badVersions.contains(version)
    }

}

// MARK: - BellerophonObservable
extension KillSwitch: BellerophonObservable {

    func apiInactive() -> Bool {
        return isApiInactive
    }

    func forceUpdate() -> Bool {
        return shouldForceUpdate ?? needsUpdate()
    }

    func retryInterval() -> TimeInterval {
        return TimeInterval(retry)
    }

    func userMessage() -> String {
        return userDisplayMessage ?? apiMessage() ?? ""
    }
    
    func setUserMessage(_ message: String) {

    }
    
}

private extension KillSwitch {

    func apiMessage() -> String? {
        return forceUpdate() ? forceUpdateUserMessage : apiInactiveUserMessage 
    }
    
}

