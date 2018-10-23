//
//  ShopViewController.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/5/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

/// View controller for shopping categories
final class ShopViewController: UIViewController, InjectedController {

    typealias ViewModelType = ShopViewModel
    var viewModel: ViewModelType!
    
    private var refreshControl: UIRefreshControl?

    @IBOutlet private weak var collectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let flowLayout = UICollectionViewFlowLayout()
        collectionView.setCollectionViewLayout(flowLayout, animated: true)
        setupViewStyle()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel.dataUpdated = {
            self.collectionView.reloadData()
        }
        
        if let refreshControl = refreshControl {
            collectionView.refreshControl = refreshControl
        }
    }
    
    func add(refreshControl: UIRefreshControl) {
        self.refreshControl = refreshControl
    }

    private func setupViewStyle() {
        view.backgroundColor = UIColor.backgroundColor()
    }
}

extension ShopViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func numberOfSectionsInCollectionView(collectionView: UICollectionView) -> Int {
        return viewModel.numberOfSections
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfItemsInSection(section: section)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: CategoryCell = collectionView.dequeueCollectionCell(indexPath: indexPath)
        let model = viewModel.viewModelForCellAtIndex(indexPath: indexPath)
        cell.categoryTitleLabel.text = model.title
        cell.categoryImageView.setImage(url: model.image)
        
        return cell
    }
    
    func collectionView(_ sizeForItemAtcollectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return collectionViewCellSize()
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        insetForSectionAt section: Int) -> UIEdgeInsets {
        
        return collectionViewLayoutInsets()
    }
    
    /// Tracks the category title when a user taps into a category in the shopping view controller.
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = viewModel.viewModelForCellAtIndex(indexPath: indexPath)
        model.trackCategoryViewed()
    }
}

extension ShopViewController {
    
    /// Calculates the cell size based on the current device size
    func collectionViewCellSize() -> CGSize {
        
        /// Based on design file @ 1x on 6S
        let designatedWidth: CGFloat = 172.0
        let designatedHeight: CGFloat = 210.0
        
        let screenWidth = UIScreen.main.bounds.size.width
        let screenHeight = UIScreen.main.bounds.size.height
        let width = screenWidth * (designatedWidth / 375.0)
        let height = screenHeight * (designatedHeight / 667.0)
        
        return CGSize(width: width, height: height)
    }
    
    func collectionViewCellLabelHeight() -> CGFloat {
        
        /// Based on design file @ 1x on 6S
        let designatedLabelHeight: CGFloat = 44.0

        let cellSizeHeight = collectionViewCellSize().height
        return cellSizeHeight - designatedLabelHeight
    }
    
    /// Calculates the collection view layout insets based on the current device size
    func collectionViewLayoutInsets() -> UIEdgeInsets {
        
        /// Based on design file @ 1x on 6S
        let designatedHorizontalInset: CGFloat = 7.0
        let designatedVerticalInset: CGFloat = 15.0
        
        let screenWidth = UIScreen.main.bounds.size.width
        let screenHeight = UIScreen.main.bounds.size.height
        let horizontalInset = screenWidth * (designatedHorizontalInset / 375.0)
        let verticalInset = screenHeight * (designatedVerticalInset / 667.0)
        
        return UIEdgeInsets(top: verticalInset, left: horizontalInset, bottom: verticalInset, right: horizontalInset)
    }
}
