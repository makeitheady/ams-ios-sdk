//
//  MainStore.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire
import AMS_SDK

internal struct MainStore: Store {
    
    private let manager: DataRetriever
    
    init(manager: DataRetriever) {
        self.manager = manager
    }
    
    /**
     Retrieves all content
     
     - parameter completed: completed closure
     */
    func getAllContent(completion: @escaping (Result<Content>) -> ()) {
        AmsSDK.network?.request(endpoint: MainRouter(endPoint: .Features), completion: completion)
    }
}
