//
//  AlamofireNetworkProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

final class AlamofireNetworkProvider<T: AmsAPIEnvironment>: NetworkProvider {
    
    let environmentProvider: EnvironmentProvider<T>
    
    init(environmentProvider: EnvironmentProvider<T>) {
        self.environmentProvider = environmentProvider
    }
    
    func request<T: Decodable>(endpoint: Endpoint, completion: @escaping (Result<T>) -> ()) {
        request(endpoint: endpoint.path,
                method: endpoint.method,
                parameters: endpoint.requestParameters(environmentProvider: environmentProvider),
                headers: endpoint.headers,
                completion: completion)
    }
}

private extension AlamofireNetworkProvider {
    
    func request<T: Decodable>(endpoint: String,
                               method: HTTPMethod,
                               parameters: Parameters?,
                               headers: [String : String]?,
                               completion: @escaping (Result<T>) -> ()) {
        
        Alamofire.request(requestURL(endpoint: endpoint),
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
    
    func requestURL(endpoint: String) -> URL {
        guard let endpoint = endpoint.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            let url = URL(string: endpoint, relativeTo: environmentProvider.currentEnvironment.baseURL) else {
                fatalError("Request url is not a valid url")
        }
        return url
    }
}
