//
//  Router.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire
import AMS_SDK

typealias Parameters = [String: Any]?

internal protocol Router: Endpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var parameters: Parameters { get }
    var encoding: ParameterEncoding { get }
    var requestUrl: URL { get }
    var baseURL: URL { get }
}

extension Router {
    
    var baseURL: URL {
        return Environment.defaultEnvironment.currentBaseURL()
    }
    
    var baseParams: Parameters {
        return ["date": dateString,
                "hash": hashedDate]
    }
    
    var requestUrl: URL {
        guard let endpoint = path.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            let url = URL(string: endpoint, relativeTo: baseURL) else {
                fatalError("Request url is not a valid url")
        }
        return url
    }
    
    var encoding: ParameterEncoding {
        return URLEncoding.default
    }
    
    private var dateString: String {
        return Environment.defaultEnvironment.currentFormattedDate()
    }
    
    private var hashedDate: String {
        return Environment.defaultEnvironment.currentHashedDate()
    }
}
