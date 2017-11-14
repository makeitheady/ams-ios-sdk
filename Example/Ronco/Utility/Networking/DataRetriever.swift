//
//  DataRetriever.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire

internal protocol DataRetriever {
    func executeRequest<T: Decodable>(router: Router, completion: @escaping (Result<T>) -> ())
}
