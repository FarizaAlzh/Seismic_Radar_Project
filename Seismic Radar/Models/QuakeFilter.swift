//
//  QuakeFilter.swift
//  Seismic Radar
//
//  Created by Фариза on 16.12.2026.
//

import Foundation

struct QuakeFilter {
    var period: Period = .week
    var minMagnitude: Double = 4.5
    var reviewedOnly: Bool = false
    var sortOrder: SortOrder = .time
}
