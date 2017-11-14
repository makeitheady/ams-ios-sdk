//
//  CategoryCellViewModel.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/7/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Simcoe

/**
 *  Category cell view model
 */
internal struct CategoryCellViewModel: CellViewModel {
    
    /// Image Url
    var image: URL? {
        return URL(string: category.images.first?.url ?? "")
    }
    
    /// Category title
    var title: String  {
        return category.text
    }
    
    private let category: Category
    
    init(category: Category) {
        self.category = category
    }
}

// MARK: Analytics

extension CategoryCellViewModel {
    
    func trackCategoryViewed() {
        Simcoe.trackCategoryViewedEvent(content: title)
    }
}
