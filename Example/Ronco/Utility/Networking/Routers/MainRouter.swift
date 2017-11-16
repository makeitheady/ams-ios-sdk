//
//  MainRouter.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/7/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit
import Alamofire

internal enum MainEndpoint {
    case Features
    case KillSwitch
    case Update(user: Any)
    
    var path: String {
        switch self {
        case .KillSwitch:
            return "killswitch/status/demo/ios"
        case .Features:
            #if INTERNAL
            return "/v1/demo/all.json"
            #else
                guard let infoDictionary = Bundle.main.infoDictionary,
                    let bundleName: String = infoDictionary["CFBundleName"] as? String,
                    let partnerName: String = bundleName.components(separatedBy: " ").last?.lowercased() else {
                    fatalError("Could not build URL from project target name")
                }
            return "/v1/demo-\(partnerName)/v1/navigation/all.json"
            #endif
        default:
            return ""
        }
    }
}

internal struct MainRouter {
    
    let endPoint: MainEndpoint
    init(endPoint: MainEndpoint) {
        self.endPoint = endPoint
    }

}

extension MainRouter: Router {
    
    var method: HTTPMethod {
        switch endPoint {
        case .Features:
            return .get
        case .Update(_):
            return .put
        case .KillSwitch:
            return .get
        }
    }
    
    var path: String {
        return endPoint.path
    }
    
    var parameters: Parameters {
        switch endPoint {
        case .Features:
            return baseParams
        case .Update(_):
            return nil
        case .KillSwitch:
            return nil
        }
    }
    
    var enableLookAhead: Bool {
        switch endPoint {
        case .Features:
            return true
        default:
            return false
        }
    }
}
