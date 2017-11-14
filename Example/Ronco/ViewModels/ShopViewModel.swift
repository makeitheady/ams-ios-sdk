//
//  ShopViewModel.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

/// Shop & category view model
final class ShopViewModel: ViewModel {
    
    var dataUpdated: (() -> Void)?
    
    fileprivate var categories = [Category]()
    
    typealias StoreType = MainStore
    init(store: StoreType) {
        
    }
    
    func updateContentWithData(data: Content) {
        categories = data.categories
        dataUpdated?()
    }
}

extension ShopViewModel: DataSourceProvider {
    
    typealias ViewModelType = CategoryCellViewModel
    
    var numberOfSections: Int {
        return 1
    }
    
    func numberOfItemsInSection(section: Int) -> Int {
        return categories.count
    }
    
    func viewModelForCellAtIndex(indexPath: IndexPath) -> ViewModelType {
        return ViewModelType(category: categories[indexPath.row])
    }
}
