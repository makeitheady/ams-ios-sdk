//
//  APIEnvironment.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire
import Yoshi

/// Data needed for an API environment.
public final class APIEnvironment: YoshiEnvironment, Codable {
    
    /// Name of the environment. Used as a unique id.
    public var name: String
    
    /// Base url of the environment.
    public var baseURL: URL
    
    /// Date of the current api environment.
    var date = Date()
    
    /// AMS Secret used to encrypt date.
    var secret: String
    
    /// Base params of the application, used to bundle encryption.
    var baseParams: Parameters {
        return ["date": date.sha1HashForDate(secret: secret).date,
                "hash": date.sha1HashForDate(secret: secret).hash]
    }
    
    public init(name: String, secret: String, baseURL: URL) {
        self.name = name
        self.secret = secret
        self.baseURL = baseURL
    }
}
