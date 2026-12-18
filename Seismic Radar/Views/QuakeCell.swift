//
//  QuakeCell.swift
//  Seismic Radar
//
//  Created by Фариза on 17.12.2026.
//

import UIKit

final class QuakeCell: UITableViewCell {

    @IBOutlet private weak var circleView: UIView!
    @IBOutlet private weak var magnitudeLabel: UILabel!
    @IBOutlet private weak var placeLabel: UILabel!
    @IBOutlet private weak var detailsLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        circleView.layer.cornerRadius = 22
        circleView.clipsToBounds = true
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        magnitudeLabel.text = nil
        placeLabel.text = nil
        detailsLabel.text = nil
        circleView.backgroundColor = .systemGray5
    }

    // MARK: - Configure

    func configure(with quake: Earthquake) {
        magnitudeLabel.text = quake.magnitudeText
        placeLabel.text = quake.placeName
        circleView.backgroundColor = MagnitudeLevel(magnitude: quake.magnitude).color

        var details = [quake.timeAgo, "\(quake.depthText) deep"]
        if quake.hasTsunami {
            details.append("tsunami")
        }
        detailsLabel.text = details.joined(separator: " · ")
    }
}
