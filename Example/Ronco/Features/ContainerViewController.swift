//
//  ContainerViewController.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/6/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import UIKit

/// Container for the featured and categories view controllers
final class ContainerViewController: UIViewController, InjectedController {
    
    var viewModel: ContainerViewModel! {
        didSet {
            retrieveContent()
        }
    }

    @IBOutlet fileprivate weak var segmentController: UnderliningSegmentedControl!
    @IBOutlet fileprivate weak var scrollView: UIScrollView!
    
    fileprivate lazy var refreshControlBuilder: RefreshControlBuilder = {
        let builder = RefreshControlBuilder()
        builder.delegate = self
        return builder
    }()
    
    fileprivate var shopController: ShopViewController?
    fileprivate var featuredController: FeaturedViewController?
    fileprivate var killSwitchPresented = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupSegmentedControl()

        if let tabFrame = tabBarController?.tabBar.frame {
            tabBarController?.tabBar.frame = CGRect(x: 0, y: -60, width: tabFrame.width, height: tabFrame.height)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == FeaturedViewController.segueIdentifier {
            guard let featuredController = segue.destination as? FeaturedViewController else {
                return
            }
            self.featuredController = featuredController
            featuredController.viewModel = viewModel.featuredViewModel
            featuredController.add(refreshControl: refreshControlBuilder.build())
            
        } else if segue.identifier == ShopViewController.segueIdentifier {
            guard let shopViewController = segue.destination as? ShopViewController else {
                return
            }
            self.shopController = shopViewController
            shopViewController.viewModel = viewModel.shopViewModel
            shopViewController.add(refreshControl: refreshControlBuilder.build())
        }
    }
    
    private func setupSegmentedControl() {
        var segmentFrame = segmentController.frame
        segmentFrame.origin.x = 0
        segmentFrame.size.width = UIScreen.main.bounds.size.width - 16
        segmentController.frame = segmentFrame
        
        segmentController.removeBorders(selectedColor: UIColor.amsSegmentedControlSelectedColor(),
                                        unselectedColor: UIColor.amsSegmentedControlUnselectedColor())
        segmentController.setSelectedIndex(index: 0, animated: false)
    }
    
    private func retrieveContent(handler: @escaping () -> () = {}) {
        view.showActivityIndicator()
        viewModel.retrieveAllContent { [weak self] content in
            self?.view.hideActivityIndicator()
            handler()
        }
    }
    
    private func retry(interval: Int) {
//        let time = DispatchTime.now(dispatch_time_t(DispatchTime.now()), Int64(interval) * Int64(NSEC_PER_SEC))
//        dispatch_after(time, dispatch_get_main_queue()) {
//            self.checkAppVersion()
//            self.retrieveContent()
//        }
    }
    
    @IBAction private func segmentValueChanged(segment: UISegmentedControl) {
        let index = segment.selectedSegmentIndex
        let xValue = scrollView.frame.size.width * CGFloat(index)
        UIView.animate(withDuration: 0.3) {
            self.scrollView.contentOffset = CGPoint(x: xValue, y: 0)
        }
    }
    
    @IBAction private func refreshData(sender: AnyObject) {
        retrieveContent()
    }
}

extension ContainerViewController: RefreshControlDelegate {
    
    func didFinishRefresh(completion: @escaping () -> ()) {
        viewModel.retrieveAllContent { _ in
            completion()
        }
    }
}

extension ContainerViewController: UIScrollViewDelegate {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let page = pageForScrollView(scrollView: scrollView)
        segmentController.setSelectedIndex(index: page, animated: true)
    }
    
    func pageForScrollView(scrollView: UIScrollView) -> Int {
        let pageWidth = scrollView.frame.size.width
        let fractionalPage = scrollView.contentOffset.x / pageWidth
        return lroundf(Float(fractionalPage))
    }
}
