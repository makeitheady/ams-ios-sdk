//
//  Endpoint.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/16/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

public protocol Endpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var parameters: Parameters? { get }
    var headers: [String : String]? { get }
    var enableLookAhead: Bool { get }
}

extension Endpoint {
    
    public var headers: [String : String]? {
        return nil
    }
    
    public var enableLookAhead: Bool {
        return false
    }
    
    func requestParameters(environmentProvider: EnvironmentProvider) -> Parameters {
        var requestParams: Parameters = parameters ?? [:]
        if enableLookAhead {
            environmentProvider.currentEnvironment.baseParams.forEach { (k,v) in requestParams[k] = v }
        }
        return requestParams
    }
}
