//
//  DataExtension.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

extension Data {
    
    func deserialize<T: Decodable>(completion: @escaping (Result<T>) -> ()) {
       completion(deserialize())
    }
    
    func deserialize<T: Decodable>() -> Result<T> {
        let decoder = JSONDecoder()

        do {
            let object = try decoder.decode(T.self, from: self)
            return Result.success(object)
        } catch {
            return Result.failure(error)
        }
    }
}
