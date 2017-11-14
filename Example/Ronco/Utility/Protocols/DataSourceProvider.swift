//
//  DataSourceProvider.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/6/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol DataSourceProvider {
    
    associatedtype ViewModelType: CellViewModel
    
    var numberOfSections: Int { get }
    
    func numberOfItemsInSection(section: Int) -> Int
    
    func viewModelForCellAtIndex(indexPath: IndexPath) -> ViewModelType

}
