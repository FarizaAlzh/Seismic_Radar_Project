//
//  QuakeDetailViewController.swift
//  Seismic Radar
//
//  Created by Фариза on 17.12.2026.
//

import UIKit
import MapKit

final class QuakeDetailViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var mapView: MKMapView!
    @IBOutlet private weak var magnitudeLabel: UILabel!
    @IBOutlet private weak var placeLabel: UILabel!
    @IBOutlet private weak var timeLabel: UILabel!
    @IBOutlet private weak var depthLabel: UILabel!
    @IBOutlet private weak var distanceLabel: UILabel!
    @IBOutlet private weak var tsunamiLabel: UILabel!
    @IBOutlet private weak var statusLabel: UILabel!
    

    // MARK: - Properties

    var earthquake: Earthquake?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let earthquake else { return }
        title = "M \(earthquake.magnitudeText)"
        showOnMap(earthquake)
        fillLabels(with: earthquake)
    }

    // MARK: - Setup

    private func showOnMap(_ quake: Earthquake) {
        let coordinate = CLLocationCoordinate2D(latitude: quake.latitude, longitude: quake.longitude)

        let pin = MKPointAnnotation()
        pin.coordinate = coordinate
        pin.title = quake.placeName
        mapView.addAnnotation(pin)

        let region = MKCoordinateRegion(center: coordinate,
                                        latitudinalMeters: 500_000,
                                        longitudinalMeters: 500_000)
        mapView.setRegion(region, animated: false)
    }

    private func fillLabels(with quake: Earthquake) {
        magnitudeLabel.text = quake.magnitudeText
        placeLabel.text = quake.placeName
        timeLabel.text = "\(quake.dateText) · \(quake.timeAgo)"
        depthLabel.text = quake.depthText
        distanceLabel.text = quake.distanceToAlmatyText
        tsunamiLabel.text = quake.hasTsunami ? "Yes" : "No"
        statusLabel.text = quake.isReviewed ? "Reviewed" : "Automatic"
    }

    // MARK: - Actions

    @IBAction private func openWebsiteTapped(_ sender: UIButton) {
        guard let url = earthquake?.pageURL else { return }
        UIApplication.shared.open(url)
    }
}
