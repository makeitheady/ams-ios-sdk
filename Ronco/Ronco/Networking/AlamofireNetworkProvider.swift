//
//  AlamofireNetworkProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

public final class AlamofireNetworkProvider: NetworkProvider {
    
    public let environment: APIEnvironment
    
    public init(environment: APIEnvironment) {
        self.environment = environment
    }
    
    public func load<T: Decodable>(endpoint: String,
                                   method: HTTPMethod,
                                   parameters: Parameters,
                                   headers: [String : String]?,
                                   completion: @escaping (Result<T>) -> ()) {
        
        guard let endpoint = endpoint.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            let url = URL(string: endpoint, relativeTo: environment.baseURL) else {
                return
        }

        var requestParams: Parameters = environment.baseParams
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
