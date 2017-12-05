//
//  Endpoint.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/16/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

public protocol Endpoint {
    
    /// Endpoint path.
    var path: String { get }
    
    /// Network HTTP Method.
    var method: HTTPMethod { get }
    
    /// Endpoint parameters to send.
    var parameters: Parameters? { get }
    
    /// Network headers.
    var headers: [String : String]? { get }
    
    /// Flag to send date and hash for lookahead functionality.
    var enableLookAhead: Bool { get }
}

extension Endpoint {
    
    public var headers: [String : String]? {
        return nil
    }
    
    public var enableLookAhead: Bool {
        return false
    }
    
    public func requestParameters<T: AmsAPIEnvironment>(environmentProvider: EnvironmentProvider<T>) -> Parameters {
        var requestParams: Parameters = parameters ?? [:]
        if enableLookAhead {
            environmentProvider.baseParams.forEach { (k,v) in requestParams[k] = v }
        }
        return requestParams
    }
}
