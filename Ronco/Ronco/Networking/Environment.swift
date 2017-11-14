//
//  Environment.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

/// Data needed for an API environment.
public final class APIEnvironment {
    
    /// Date of the current api environment.
    var date = Date()
    
    /// Name of the environment. Used as a unique id.
    var name: String
    
    /// AMS Secret used to encrypt date.
    var secret: String
    
    /// Base url of the environment.
    var baseURL: URL
    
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
