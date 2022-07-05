//
//  APIEnvironment.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire
import YoshiInternal

/// Data needed for an API environment.
public final class APIEnvironment: AmsAPIEnvironment {
    
    /// Name of the environment. Used as a unique id.
    public var name: String
    
    /// Base url of the environment.
    public var baseURL: URL
    
    /// AMS Secret used to encrypt date.
    public var secret: String
    
    /// Kill switch path.
    public var killSwitchPath: String

    public init(name: String, secret: String, baseURL: URL, killSwitchPath: String = "") {
        self.name = name
        self.secret = secret
        self.baseURL = baseURL
        self.killSwitchPath = killSwitchPath
    }
}
