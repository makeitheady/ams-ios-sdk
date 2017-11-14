//
//  FeaturedViewController.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

/// Featured and promotions view controller
final class FeaturedViewController: UIViewController, InjectedController {

    var viewModel: FeaturedViewModel! {
        didSet {
            viewModel.dataUpdated = {
                self.tableView.reloadData()
            }
        }
    }
    
    private var refreshControl: UIRefreshControl?

    @IBOutlet private weak var tableView: UITableView!
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if let refreshControl = refreshControl {
            tableView.addSubview(refreshControl)
        }
    }

    func add(refreshControl: UIRefreshControl) {
        self.refreshControl = refreshControl
    }
}

extension FeaturedViewController: UITableViewDataSource {
    
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {
        return viewModel.numberOfSections
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfItemsInSection(section: section)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: FeaturedCell = tableView.dequeueCollectionCell(indexPath: indexPath)
        let model = viewModel.viewModelForCellAtIndex(indexPath: indexPath)
        
        cell.featuredImageView.setImage(url: model.image)
        cell.featuredTitleLabel.text = model.text
        if indexPath.section == 1 {
            cell.featuredTitleLabel.isHidden = false
        } else {
            cell.featuredTitleLabel.isHidden = true
        }
        
        return cell
    }

}

extension FeaturedViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 60
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let label = UILabel(frame: CGRect.zero)
        label.textAlignment = .center
        label.font = UIFont.foundersGroteskBoldFont(ofSize: 14)
        label.backgroundColor = UIColor.amsHeaderBackground()
        switch section {
        case 0:
            label.text = "Promotions"
        case 1:
            label.text = "Featured Content"
        default:
            label.text = ""
        }
        
        return label
    }
    
    /// Tracks the feature title when a user taps into a feature in the featured view controller.
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = viewModel.viewModelForCellAtIndex(indexPath: indexPath)
        model.trackFeatureViewed()
        
        tableView.deselectRow(at: indexPath as IndexPath, animated: true)
    }    
}

