//
//  KillSwitch.swift
//  Ronco
//
//  Created by Satinder Singh on 11/14/17.
//

import Bellerophon

/// Model to consume kill switch response
final class KillSwitch: Codable {

    /// Determines if API is inactive
    let isApiInactive: Bool

    /// Message to display if api is inactive
    let apiInactiveUserMessage: String

    /// Retry interval
    let retry: Int

    /// List of users allowed to utilize kill switch
    let userAgentWhiteList: [String]

    /// Message to display if force update is required
    let forceUpdateUserMessage: String

    /// Minimum version required for app
    let minVersion: String

    /// List of bad versions
    let badVersions: [String]

    enum CodingKeys: String, CodingKey {
        case isApiInactive = "apiInactive"
        case apiInactiveUserMessage
        case retry = "retryInterval"
        case userAgentWhiteList
        case forceUpdateUserMessage
        case minVersion
        case badVersions
    }

    fileprivate func needsUpdate() -> Bool {
        guard let info = Bundle.main.infoDictionary,
            let version = info["CFBundleShortVersionString"] as? String else {
                return false
        }

        return version < minVersion
    }

}

// MARK: - BellerophonObservable
extension KillSwitch: BellerophonObservable {

    public func apiInactive() -> Bool {
        return isApiInactive
    }

    public func forceUpdate() -> Bool {
        return needsUpdate()
    }

    public func retryInterval() -> TimeInterval {
        return TimeInterval(retry)
    }

    public func userMessage() -> String {
        return apiInactiveUserMessage
    }

}

