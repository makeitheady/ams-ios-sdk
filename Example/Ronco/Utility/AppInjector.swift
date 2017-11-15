//
//  AppInjector.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

/**
 *  Dependecny Injector 
 */
internal struct AppInjector {
    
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
