//
//  DataExtension.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

extension Data {
    
    func deserializeObject<T: Decodable>(completion: @escaping (Result<T>) -> ()) {
        let decoder = JSONDecoder()
        do {
            let object = try decoder.decode(T.self, from: self)
            completion(Result.success(object))
        }
        catch {
            completion(Result.failure(CustomError.error(message: "Object Serialization Failed")))
        }
    }
}
