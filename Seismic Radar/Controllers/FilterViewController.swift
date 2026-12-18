//
//  FilterViewController.swift
//  Seismic Radar
//
//  Created by Фариза on 18.12.2026.
//

import UIKit

    // MARK: - FilterViewControllerDelegate

    protocol FilterViewControllerDelegate: AnyObject {
        func didApply(filter: QuakeFilter)
    }

    // MARK: - FilterViewController

    final class FilterViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var periodSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var magnitudeSlider: UISlider!
    @IBOutlet private weak var magnitudeValueLabel: UILabel!
    @IBOutlet private weak var reviewedSwitch: UISwitch!

    // MARK: - Properties

    var filter = QuakeFilter()
    weak var delegate: FilterViewControllerDelegate?
        

    override func viewDidLoad() {
        super.viewDidLoad()
        setupControls()
    }

    // MARK: - Setup

    private func setupControls() {
        periodSegmentedControl.selectedSegmentIndex = filter.period.rawValue
        magnitudeSlider.minimumValue = 2.5
        magnitudeSlider.maximumValue = 7.0
        magnitudeSlider.value = Float(filter.minMagnitude)
        reviewedSwitch.isOn = filter.reviewedOnly
        updateMagnitudeLabel()
    }

    private func updateMagnitudeLabel() {
        magnitudeValueLabel.text = "Min. magnitude: " + String(format: "%.1f", filter.minMagnitude)
    }

    // MARK: - Actions

    @IBAction private func periodChanged(_ sender: UISegmentedControl) {
        guard let period = Period(rawValue: sender.selectedSegmentIndex) else { return }
        filter.period = period
    }

    @IBAction private func magnitudeChanged(_ sender: UISlider) {
        let rounded = (sender.value * 2).rounded() / 2
        sender.value = rounded
        filter.minMagnitude = Double(rounded)
        updateMagnitudeLabel()
    }

    @IBAction private func reviewedChanged(_ sender: UISwitch) {
        filter.reviewedOnly = sender.isOn
    }

    @IBAction private func applyTapped(_ sender: UIButton) {
        delegate?.didApply(filter: filter)
        dismiss(animated: true)
    }

    @IBAction private func cancelTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
