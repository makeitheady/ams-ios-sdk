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
        
        let provider = EnvironmentProvider(currentEnvironment: staging, availableEnvironments: [development, staging, release])
        
        if let window = window {
            let config = KillSwitchViewConfiguration.viewModel(createKillSwitchViewModel())
            let endpoint = KillSwitchEndpoint(path: MainRouter(endPoint: .KillSwitch).path)
            let killSwitchConfig = KillSwitchConfiguration(window: window, endpoint: endpoint, killSwitchViewConfiguration: config, delegate: nil)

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

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        Ronco.checkAppStatus() { (error) in
            print(error)
        }
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }


}

