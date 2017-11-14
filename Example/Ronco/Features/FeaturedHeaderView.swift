//
//  FeaturedHeaderView.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/13/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

final class FeaturedHeaderView: UICollectionReusableView {
    
    var title: String = "" {
        didSet {
            titleLabel.text = title
        }
    }
    
    @IBOutlet private weak var titleLabel: UILabel!
}
