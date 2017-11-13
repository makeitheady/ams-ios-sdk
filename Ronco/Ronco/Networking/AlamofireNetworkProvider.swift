//
//  AlamofireNetworkProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

public final class AlamofireNetworkProvider: NetworkProvider {
    
    public let baseUrl: URL
    
    private let amsSecret: String
    private var baseParams: Parameters {
        return ["date": dateString,
                "hash": hashedDate]
    }
    
    public init(baseUrl: URL, amsSecret: String) {
        self.baseUrl = baseUrl
        self.amsSecret = amsSecret
    }
    
    public func load<T: Decodable>(endpoint: String,
                                   method: HTTPMethod,
                                   parameters: Parameters,
                                   headers: [String : String]?,
                                   completion: @escaping (Result<T>) -> ()) {
        
        guard let endpoint = endpoint.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            let url = URL(string: endpoint, relativeTo: baseUrl) else {
                return
        }

        var requestParams: Parameters = baseParams
        parameters.forEach { (k,v) in requestParams[k] = v }
        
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

extension AlamofireNetworkProvider {
    
    private var dateString: String {
        return "Environment.defaultEnvironment.currentFormattedDate()"
    }
    
    private var hashedDate: String {
        return "Environment.defaultEnvironment.currentHashedDate()"
    }
}
