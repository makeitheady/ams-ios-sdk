//
//  AppDelegate.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/2017.
//  Copyright (c) 2017 Jonathan Samudio. All rights reserved.
//

import UIKit
import AMS_SDK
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
                                         baseURL: URL(string: "http://qa.ams.prolific.io")!,
                                         killSwitchPath: MainRouter(endPoint: .KillSwitch).path)
        
        let staging = APIEnvironment(name: "Staging",
                                     secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                                     baseURL: URL(string: "https://staging.ams.prolific.io")!,
                                     killSwitchPath: MainRouter(endPoint: .KillSwitch).path)
        
        let release = APIEnvironment(name: "Release",
                                     secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                                     baseURL: URL(string: "http://static.ams.prolific.io")!,
                                     killSwitchPath: MainRouter(endPoint: .KillSwitch).path)
        
        let provider = EnvironmentProvider(environments: [development, staging, release])
        
        if let window = window {
            let config = KillSwitchViewConfiguration.viewModel(createKillSwitchView())
            let forceUpdateConfig = KillSwitchViewConfiguration.viewModel(createForceUpdateView())
            let killSwitchConfig = KillSwitchConfiguration(window: window,
                                                           killSwitchViewConfiguration: config,
                                                           forceUpdateViewConfiguration: forceUpdateConfig, delegate: nil)

            AmsSDK.configure(environmentProvider: provider,
                            debugMenuConfiguration: menuConfig,
                            killSwitchConfiguration: killSwitchConfig)
        }
        
        AmsSDK.checkAppStatus()
        
        return Application().run()
    }

    private func createKillSwitchView() -> DefaultKillSwitchView {
        let tempImage = UIImage(named: "second")!
        let attributes: [NSAttributedStringKey : Any] = [.foregroundColor: UIColor.white]
        let viewModel = KillSwitchViewModel(backgroundColor: .green,
                                            image: tempImage,
                                            labelAttributes: attributes)
        return DefaultKillSwitchView(viewModel: viewModel)
    }

    private func createForceUpdateView() -> DefaultKillSwitchView {
        let tempImage = UIImage(named: "second")!
        let attributes: [NSAttributedStringKey : Any] = [.foregroundColor: UIColor.white]
        let viewModel = KillSwitchViewModel(backgroundColor: .blue,
                                            image: tempImage,
                                            labelAttributes: attributes)
        return DefaultKillSwitchView(viewModel: viewModel)
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        AmsSDK.checkAppStatus() { (error) in
            print(error)
        }
    }
}
