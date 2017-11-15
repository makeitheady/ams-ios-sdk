//
//  NetworkProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation
import Alamofire

public protocol NetworkProvider {
    
    var environmentProvider: EnvironmentProvider { get }
    
    func load<T: Decodable>(endpoint: String,
                            method: HTTPMethod,
                            parameters: Parameters?,
                            headers: [String : String]?,
                            completion: @escaping (Result<T>) -> ())
}
