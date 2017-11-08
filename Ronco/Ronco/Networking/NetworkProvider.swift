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
    
    var date: Date { get set }
    var baseUrl: URL { get }
    
    func load<T: Decodable>(url: URL,
                            method: HTTPMethod,
                            parameters: Parameters,
                            headers: [String : String]?,
                            completion: @escaping (Result<T>) -> ())
}
