//
//  AppInjector.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Yoshi

/**
 *  Dependecny Injector 
 */
internal struct AppInjector {
    
//    func environmentManager() -> EnvironmentManagerMenu {
//        let production = EnvironmentMangerMenuItem(name: "Production", environmentState: .Production, selected: true)
//        let development = EnvironmentMangerMenuItem(name: "Development", environmentState: .Development, selected: false)
////        let items: [YoshiTableViewMenuItem] = [production, development]
//
//        return EnvironmentManagerMenu(title: "AMS Environment", subtitle: "Which to choose??", displayItems: items, didSelectDisplayItem: { (displayItem) in
//            guard let item = displayItem as? EnvironmentMangerMenuItem else {
//                fatalError("Yoshi table item is not of Envrionemtn Item type")
//            }
//
//            let state = item.environment
//            switch state {
//            case .Production:
//                print("SETTING PRODUCTION ENVIRONMENT")
//                self.environment().setEnvironmentToProduction()
//            case .Development:
//                print("SETTING DEVELOPMENT ENVIRONMENT")
//                self.environment().setEnvironmentToDevelop()
//            }
//        })
    
//    }
    
//    func dateEnvironmentManager() -> DateEnvironmentMenu {
//        return DateEnvironmentMenu(title: "Date", subtitle: "", selectedDate: Date(), didUpdateDate: { (date) in
//            self.environment().setDate(date: date)
//        })
//    }
    
    func applyStyle() {
        ApplicationStyle().apply()
    }
    
    func buildDeployer() -> BuildDeployer {
        return Hockey()
    }
    
    func containerViewModel() -> ContainerViewModel {
        return ContainerViewModel(store: mainStore(), featuredModel: featuredViewModel(), shopModel: shopViewModel())
    }
    
    private func environment() -> Environment {
        return Environment.defaultEnvironment
    }
    
    private func featuredViewModel() -> FeaturedViewModel {
        return FeaturedViewModel(store: mainStore())
    }
    
    private func shopViewModel() -> ShopViewModel {
        return ShopViewModel(store: mainStore())
    }
    
    private func mainStore() -> MainStore {
        return MainStore(manager: apiManager())
    }
    
    private func apiManager() -> APIManager {
        return APIManager()
    }
    
}
