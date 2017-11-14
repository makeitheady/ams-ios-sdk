//
//  CollectionView.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

extension UICollectionView {
    
    func dequeueCollectionCell<T: CollectionViewCell>(indexPath: IndexPath) -> T {
        guard let cell = self.dequeueReusableCell(withReuseIdentifier: T.reuseIdentifier , for: indexPath) as? T else {
            fatalError()
        }
        
        return cell
    }
    
}
