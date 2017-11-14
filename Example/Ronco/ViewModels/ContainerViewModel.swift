//
//  ContainerViewModel.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/6/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Alamofire

/**
 *  View model for the container view
 */
final class ContainerViewModel: ViewModel {
    
    typealias StoreType = MainStore
    
    /// Main connection store
    let store: MainStore
    
    /// View model for the featured controller
    let featuredViewModel: FeaturedViewModel
    
    /// View mdoel for the shop / categories
    let shopViewModel: ShopViewModel
    
    /**
     Initializer for the container view
     
     - parameter store:         Connection store
     - parameter featuredModel: Featured view model
     - parameter shopModel:     Shop view model
     
     - returns: self
     */
    init(store: StoreType, featuredModel: FeaturedViewModel, shopModel: ShopViewModel) {
        self.store = store
        self.featuredViewModel = featuredModel
        self.shopViewModel = shopModel
    }
    
    required init(store: StoreType) {
        fatalError("Should not use this initializer")
    }
    
    func checkAppVersion(state: @escaping (AppState) -> Void) {
        store.checkAppVersion { (result) in
            switch result {
            case .success(let killSwitch):
                state(killSwitch.state())
            case .failure:
                state(.Active)
            }
        }
    }
    
    func retrieveAllContent(completed: @escaping (Content) -> Void) {
        store.getAllContent { (result) in
            switch result {
            case .success(let content):
                self.featuredViewModel.updateContentWithData(data: content)
                self.shopViewModel.updateContentWithData(data: content)
                completed(content)
            case .failure(_):
                break
            }
        }
    }
    
}
