//
//  KillSwitchManagerTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest

@testable import Ronco
class KillSwitchManagerTests: XCTestCase {
    
    var sut: KillSwitchManager!
    var window: UIWindow!

    override func setUp() {
        super.setUp()
        
        window = UIWindow()
        
        let killSwitchViewConfig = KillSwitchViewConfiguration.customView(FakeKillSwitchView())
        let configuration = KillSwitchConfiguration(window: window,
                                                    endpoint: "www.pleasekillmyapp.com",
                                                    killSwitchViewConfiguration: killSwitchViewConfig,
                                                    delegate: nil)
        sut = KillSwitchManager(configuration: configuration)
        
        let environment = APIEnvironment(name: "Environment", secret: "", baseURL: URL(string: "www.something.com")!)
        let provider = EnvironmentProvider(currentEnvironment: environment, availableEnvironments: [environment])
        Ronco.configure(environmentProvider: provider)
        Ronco.injectDependencies(networkProvider: FakeNetworkProvider())
    }
    
    func testInit_DefaultView() {
        let viewModel = KillSwitchViewModel(backgroundColor: UIColor.black, image: UIImage(), labelAttributes: [:])
        let killSwitchViewConfig = KillSwitchViewConfiguration.viewModel(viewModel)
        let configuration = KillSwitchConfiguration(window: window,
                                                    endpoint: "www.pleasekillmyapp.com",
                                                    killSwitchViewConfiguration: killSwitchViewConfig,
                                                    delegate: nil)
        
        sut = KillSwitchManager(configuration: configuration)
        
        XCTAssertTrue(sut.bellerophonManager.killSwitchView is DefaultKillSwitchView)
    }
    
    func testInit_CustomView() {
        let killSwitchViewConfig = KillSwitchViewConfiguration.customView(FakeKillSwitchView())
        let configuration = KillSwitchConfiguration(window: window,
                                                    endpoint: "www.pleasekillmyapp.com",
                                                    killSwitchViewConfiguration: killSwitchViewConfig,
                                                    delegate: nil)
        
        sut = KillSwitchManager(configuration: configuration)
        
        XCTAssertTrue(sut.bellerophonManager.killSwitchView is FakeKillSwitchView)
    }
    
    func testCheckAppStatus() {
        var text = ""
        let expectedText = "Hello"
        
        sut.checkAppStatus { (_) in
            text = expectedText
        }
        sut.errorHandler?(CustomError.error(message: ""))
        
        XCTAssertEqual(text, expectedText)
    }
}

