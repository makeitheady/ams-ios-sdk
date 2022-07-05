//
//  AmsAPIEnvironment.swift
//  Alamofire
//
//  Created by Jonathan Samudio on 12/6/17.
//

import YoshiInternal

public protocol AmsAPIEnvironment: YoshiEnvironment, Codable {
    
    /// AMS Secret used to encrypt date.
    var secret: String  { get }
    
    /// Status endpoint for the kill switch.
    var killSwitchPath: String { get }
}

extension AmsAPIEnvironment {
    
    public var secret: String {
        return ""
    }
    
    public var killSwitchPath: String {
        return ""
    }
}
