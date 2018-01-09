//
//  KillSwitchEndpoint.swift
//  Alamofire
//
//  Created by Jonathan Samudio on 11/16/17.
//

import Alamofire

/// Endpoint for the Kill switch.
public struct KillSwitchEndpoint: Endpoint {
    
    public var path: String
    public var method: HTTPMethod
    public var parameters: Parameters?
    public var headers: [String : String]?
    public var enableLookAhead: Bool
    
    public init?(path: String) {
        guard !path.isEmpty else {
            return nil
        }
        self.path = path
        method = .get
        enableLookAhead = false
    }
}
