//
//  ViewController.swift
//  Seismic Radar
//
//  Created by Фариза on 14.12.2026.
//

import UIKit
import Lottie

final class QuakeListViewController: UIViewController {

    @IBOutlet private weak var sortSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var summaryLabel: UILabel!
    @IBOutlet private weak var filterSummaryLabel: UILabel!
    @IBOutlet private weak var tableView: UITableView!

    @IBOutlet private weak var loadingView: UIStackView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    @IBOutlet private weak var errorView: UIStackView!
    @IBOutlet private weak var errorMessageLabel: UILabel!

    @IBOutlet private weak var animationContainerView: LottieAnimationView!
    @IBOutlet private weak var emptyView: UIStackView!

    // MARK: - Properties

    private var filter = QuakeFilter()
    private var earthquakes: [Earthquake] = []
    private let refreshControl = UIRefreshControl()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupEmptyAnimation()
        sortSegmentedControl.selectedSegmentIndex = filter.sortOrder.rawValue
        loadData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let selected = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selected, animated: true)
        }
    }

    // MARK: - Setup

    private func setupTableView() {
        tableView.dataSource = self
        tableView.rowHeight = UITableView.automaticDimension
        refreshControl.addTarget(self, action: #selector(refreshPulled), for: .valueChanged)
        tableView.refreshControl = refreshControl
    }
    
    private func setupEmptyAnimation() {
        animationContainerView.animation = LottieAnimation.named("empty")
        animationContainerView.loopMode = .loop
        animationContainerView.contentMode = .scaleAspectFit
    }

    // MARK: - Data

    private func loadData() {
        filterSummaryLabel.text = "Past \(filter.period) · M \(filter.minMagnitude.oneDecimal)+"
        if !refreshControl.isRefreshing {
            render(.loading)
        }

        APIService.shared.fetchEarthquakes(filter: filter) { [weak self] result in
            guard let self else { return }
            self.refreshControl.endRefreshing()

            switch result {
            case .success(let quakes):
                self.earthquakes = quakes
                self.render(quakes.isEmpty ? .empty : .loaded)
            case .failure(let error):
                self.earthquakes = []
                self.render(.error(error.localizedDescription))
            }
        }
    }

    // MARK: - State

    private func render(_ state: LoadState) {
        loadingView.isHidden = true
        errorView.isHidden = true
        emptyView.isHidden = true
        activityIndicator.stopAnimating()
        animationContainerView.stop()
        summaryLabel.text = nil

        switch state {
        case .loading:
            loadingView.isHidden = false
            activityIndicator.startAnimating()
        case .loaded:
            summaryLabel.text = QuakeStats(quakes: earthquakes).text
        case .empty:
            emptyView.isHidden = false
            animationContainerView.play()
        case .error(let message):
            errorView.isHidden = false
            errorMessageLabel.text = message
        }

        tableView.reloadData()
    }

    // MARK: - Actions

    @IBAction private func sortChanged(_ sender: UISegmentedControl) {
        guard let order = SortOrder(rawValue: sender.selectedSegmentIndex) else { return }
        filter.sortOrder = order
        loadData()
    }

    @IBAction private func retryTapped(_ sender: UIButton) {
        loadData()
    }

    @objc private func refreshPulled() {
        loadData()
    }

    // MARK: - Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case "showDetail":
            guard let detailVC = segue.destination as? QuakeDetailViewController,
                  let indexPath = tableView.indexPathForSelectedRow else { return }
            detailVC.earthquake = earthquakes[indexPath.row]

        case "showFilter":
            guard let filterVC = segue.destination as? FilterViewController else { return }
            filterVC.filter = filter
            filterVC.delegate = self

        default:
            break
        }
    }
}

    // MARK: - UITableViewDataSource

    extension QuakeListViewController: UITableViewDataSource {

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            earthquakes.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "QuakeCell", for: indexPath) as! QuakeCell
            cell.configure(with: earthquakes[indexPath.row])
            return cell
        }
    }

    // MARK: - FilterViewControllerDelegate

    extension QuakeListViewController: FilterViewControllerDelegate {

        func didApply(filter: QuakeFilter) {
            self.filter = filter
            loadData()
        }
    }
