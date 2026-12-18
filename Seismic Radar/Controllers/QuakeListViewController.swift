//
//  ViewController.swift
//  Seismic Radar
//
//  Created by Фариза on 14.12.2026.
//

import UIKit

class QuakeListViewController: UIViewController {
    
    
    @IBOutlet private weak var sortSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var summaryLabel: UILabel!
    @IBOutlet private weak var tableView: UITableView!
    
    @IBOutlet private weak var loadingView: UIStackView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    
    @IBOutlet private weak var errorView: UIStackView!
    @IBOutlet private weak var errorMessageLabel: UILabel!
    
    @IBOutlet private weak var animationContainerView: UIView!
    @IBOutlet private weak var emptyView: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction private func sortChanged(_ sender: UISegmentedControl) {
    }
    @IBAction private func retryTapped(_ sender: UIButton) {
    }
    
}

