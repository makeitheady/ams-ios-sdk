//
//  RefreshControlBuilder.swift
//  ProlificAMSPrototype
//
//  Created by Jonathan Samudio on 11/6/17.
//  Copyright © 2017 Prolific Interactive. All rights reserved.
//

import UIKit

protocol RefreshControlDelegate: class {
    func didFinishRefresh(completion: @escaping ()->())
}

final class RefreshControlBuilder {
    
    weak var delegate: RefreshControlDelegate?
    
    private var refreshControl = UIRefreshControl()
    
    func build() -> UIRefreshControl {
        refreshControl = UIRefreshControl()
        refreshControl.tintColor = UIColor.gray
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        return refreshControl
    }
    
    @objc func refreshData() {
        delegate?.didFinishRefresh(completion: {
            self.refreshControl.endRefreshing()
        })
    }
}
