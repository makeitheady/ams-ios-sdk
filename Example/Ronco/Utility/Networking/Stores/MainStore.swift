//
//  MainStore.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire
import Ronco
internal struct MainStore: Store {
    
    private let manager: DataRetriever
    
    init(manager: DataRetriever) {
        self.manager = manager
    }
    
    /**
     Checks the app version for killswitch
     
     - parameter completed: Completed closre
     */
    func checkAppVersion(completion: @escaping (Result<KillSwitch>) -> ()) {
        let router = MainRouter(endPoint: .KillSwitch)
        manager.executeRequest(router: router, completion: completion)
    }
    
    /**
     Retrieves all content
     
     - parameter completed: completed closure
     */
    func getAllContent(completion: @escaping (Result<Content>) -> ()) {
        let router = MainRouter(endPoint: .Features)
        
        Ronco.networkProvider.load(endpoint: router.endPoint.path,
                                   method: router.method,
                                   parameters: router.parameters,
                                   headers: nil, completion: completion)
    }
}
