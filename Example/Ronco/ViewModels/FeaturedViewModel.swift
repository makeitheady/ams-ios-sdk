//
//  FeaturedViewModel.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

/// Featured view model
final class FeaturedViewModel: ViewModel {
    typealias StoreType = MainStore
    
    var dataUpdated: (() -> ())?
    
    fileprivate var featured = [Feature]()
    fileprivate var settings = [Setting]()
    fileprivate let store: StoreType
    
    init(store: StoreType) {
        self.store = store
    }
    
    
    func updateContentWithData(data: Content) {
        featured = data.features
        settings = data.settings
        dataUpdated?()
    }
}

extension FeaturedViewModel: DataSourceProvider {
    
    typealias ViewModelType = FeaturedCellViewModel
    
    var numberOfSections: Int {
        return 2
    }
    
    func numberOfItemsInSection(section: Int) -> Int {
        switch section {
        case 0:
            return settings.count
        case 1:
            return featured.count
        default:
            return 0
        }
    }
    
    func viewModelForCellAtIndex(indexPath: IndexPath) -> ViewModelType {
        switch indexPath.section {
        case 0:
            return FeaturedCellViewModel(feature: settings[indexPath.row])
        case 1:
            return FeaturedCellViewModel(feature: featured[indexPath.row])
        default:
            fatalError()
        }
    }
    
    func sizeForItemAtIndex(boundingBox: CGFloat, indexPath: IndexPath) -> CGSize {
        switch indexPath.section {
        case 0:
            return CGSize(width: boundingBox - 40, height: 100)
        case 1:
            return CGSize(width: boundingBox - 40, height: 200)
        default:
            return CGSize(width: boundingBox - 40, height: 100)
        }
    }
}
