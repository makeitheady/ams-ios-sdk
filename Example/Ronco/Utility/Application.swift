//
//  Application.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

internal struct Application {
    
    let injector: AppInjector
    
    init() {
        injector = AppInjector()
        injector.buildDeployer().run()
        injector.applyStyle()
    }
    
    func run() -> Bool {
        
        guard let delegate = UIApplication.shared.delegate as? AppDelegate,
            let window = delegate.window,
            let tabBarController = window.rootViewController as? RootTabBarViewController,
            let navigationController = tabBarController.viewControllers?.first as? UINavigationController,
            let containerController = navigationController.topViewController as? ContainerViewController else {
            fatalError("ERROR IN APPLICATION OBJECT")
        }
        
//        tabBarController.setupEnvironment(environment: injector.environmentManager(),
//                                          dateEnvironment: injector.dateEnvironmentManager())
        
        containerController.viewModel = injector.containerViewModel()
        
        let analyticsManager = AnalyticsManager()
        analyticsManager.startSimcoe()
        
        return true
    }
}
