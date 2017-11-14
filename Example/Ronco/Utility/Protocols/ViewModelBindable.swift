//
//  ViewModelBindable.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

internal protocol ViewModelBindable {
    associatedtype ViewModelType: ViewModel
    var viewModel: ViewModelType! { get set }
}
