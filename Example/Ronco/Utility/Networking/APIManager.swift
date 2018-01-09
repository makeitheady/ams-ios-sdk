//
//  APIManager.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire
import AMS_SDK

typealias Headers = [String: String]

internal struct APIManager: DataRetriever {
    
    var headers: Headers {
        return [:]
    }
    
    func executeRequest<T: Decodable>(router: Router, completion: @escaping (Result<T>) -> ()) {
        Alamofire.request(router.requestUrl,
                          method: router.method,
                          parameters: router.parameters,
                          encoding: router.encoding,
                          headers: headers).responseJSON { (response) in
                            
                            if AmsSDK.killSwitchManager?.displayKillSwitchIfNeeded(responseData: response.data) ?? false {
                                return
                            }
                            
                            if let error = response.error {
                                completion(Result.failure(error))
                            } else {
                                response.data?.deserializeObject(completion: completion)
                            }                            
        }
    }
}
