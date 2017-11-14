//
//  FeaturedCellViewModel.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/6/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import Simcoe

/**
 *  Featured cell view model
 */
internal struct FeaturedCellViewModel: CellViewModel {
    
    var image: URL? {
        return URL(string: feature.images.first?.url ?? "")
    }
    
    var text: String {
        return feature.text
    }
    
    private let feature: FeaturePromotion
    init(feature: FeaturePromotion) {
        self.feature = feature
    }
}

// MARK: Analytics

extension FeaturedCellViewModel {
    
    func trackFeatureViewed() {
        Simcoe.trackFeatureViewedEvent(content: text)
    }
}
