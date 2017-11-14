//
//  Connected.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol Connected {
    associatedtype StoreType: Store
    init(store: StoreType)
}
