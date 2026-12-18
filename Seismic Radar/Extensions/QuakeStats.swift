//
//  QuakeStats.swift
//  Seismic Radar
//
//  Created by Фариза on 18.12.2026.
//

import Foundation

struct QuakeStats {

    let count: Int
    let maxMagnitude: Double
    let tsunamiCount: Int


    init(quakes: [Earthquake]) {
        count = quakes.count
        maxMagnitude = quakes.max(by: { $0.magnitude < $1.magnitude })?.magnitude ?? 0
        tsunamiCount = quakes.filter { $0.hasTsunami }.count
    }

    var text: String {
        var parts = [
            count == 1 ? "1 event" : "\(count) events",
            "max M \(maxMagnitude.oneDecimal)"
        ]
        if tsunamiCount > 0 {
            parts.append("\(tsunamiCount) with tsunami")
        }
        return parts.joined(separator: " · ")
    }
}
