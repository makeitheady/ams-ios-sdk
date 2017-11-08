//
//  AlamofireNetworkProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

internal enum CustomError: Error {
    case error(message: String)
}

public final class AlamofireNetworkProvider: NetworkProvider {
    
    public var date = Date()
    public let baseUrl: URL
    
    public init(baseUrl: URL) {
        self.baseUrl = baseUrl
    }
    
    public func load<T: Decodable>(url: URL,
                            method: HTTPMethod,
                            parameters: Parameters,
                            headers: [String : String]?,
                            completion: @escaping (Result<T>) -> ()) {
        
        Alamofire.request(url,
                          method: method,
                          parameters: parameters,
                          encoding: URLEncoding.default,
                          headers: headers).responseJSON { (response) in
                            
                            if let error = response.error {
                                completion(Result.failure(error))
                            } else {
                                response.data?.deserializeObject(completion: completion)
                            }
        }
    }
}


func loadNavigation<T: Decodable>(date: Date? = nil, completion: @escaping (Result<[T]>) -> Void) {
    var path = "categories"
    if let date = date {
        path += "?date=\(DateFormatter.amsDateFormatter.string(from: date))"
    }
//    executeRequest(path: path,
//                   method: .get,
//                   completion: completion)
}
