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
        
    func request<T: Decodable>(endpoint: Endpoint, completion: @escaping (Result<T, Error>) -> ())
}
