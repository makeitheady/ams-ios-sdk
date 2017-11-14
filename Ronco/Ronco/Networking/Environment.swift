//
//  Environment.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

public final class APIEnvironment {
    var date = Date()
    var name: String
    var secret: String
    var baseURL: URL
    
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
