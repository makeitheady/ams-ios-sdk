//
//  AppDelegate.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/2017.
//  Copyright (c) 2017 Jonathan Samudio. All rights reserved.
//

import UIKit
import Ronco
import PAPIClient

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplicationLaunchOptionsKey: Any]?) -> Bool {
        
        
        let menuConfig = DebugMenuConfiguration(enableDateSelector: true,
                                                enableEnvironmentSwitcher: true,
                                                additionalMenuItems: [],
                                                invocations: [.shakeMotionGesture])
        
        let development = APIEnvironment(name: "Development",
                                         secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                                         baseURL: URL(string: "http://qa.ams.prolific.io")!)
        
        let staging = APIEnvironment(name: "Staging",
                                     secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                                     baseURL: URL(string: "https://staging.ams.prolific.io")!)
        
        let release = APIEnvironment(name: "Release",
                                     secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                                     baseURL: URL(string: "http://static.ams.prolific.io")!)
        
        let provider = EnvironmentProvider(environments: [development, staging, release])
        
        
        
        
        
        if let window = window {
            let config = KillSwitchViewConfiguration.customView(<#T##UIView & KillSwitchManipulator#>)
            
            // Environment
            // Update for environment provider
            let endpoint = KillSwitchEndpoint(path: MainRouter(endPoint: .KillSwitch).path)
            
            
            let killSwitchConfig = KillSwitchConfiguration(window: window,
                                                           endpoint: endpoint,
                                                           killSwitchViewConfiguration: config, delegate: nil)

            Ronco.configure(environmentProvider: provider,
                            debugMenuConfiguration: menuConfig,
                            killSwitchConfiguration: killSwitchConfig)
        }
        
        Ronco.checkAppStatus()
        
        return Application().run()
    }

    private func createKillSwitchViewModel() -> KillSwitchViewModel {
        let tempImage = UIImage(named: "second")!
        let attributes: [NSAttributedStringKey : Any] = [.foregroundColor: UIColor.white]
        return KillSwitchViewModel(backgroundColor: .green,
                                   image: tempImage,
                                   labelAttributes: attributes)
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        Ronco.checkAppStatus() { (error) in
            print(error)
        }
    }
}
