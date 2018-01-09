//
//  FakeNetworkProvider.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire
@testable import Ronco

final class FakeNetworkProvider: NetworkProvider {
    
    var requestWasCalled = false
    
    func request<T: Decodable>(endpoint: String,
                               method: HTTPMethod,
                               parameters: Parameters?,
                               headers: [String : String]?,
                               completion: @escaping (Result<T>) -> ()) {
        
        requestWasCalled = true
    }
}
