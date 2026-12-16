//
//  Enums.swift
//  Seismic Radar
//
//  Created by Фариза on 15.12.2026.
//

import UIKit

// Mark - SoftOrder

enum SortOrder: Int {
    case magnitude
    case time
    
    var apiValue: String{
        switch self {
        case .magnitude:
            return "magnitude"
        case .time:
            return "time"
        }
    }
}

// Mark - Period

enum Period: Int {
    case hour
    case day
    case week
    case month
    
    var timeInterval: TimeInterval {
        switch self {
        case .hour:
            return 60 * 60
        case .day:
            return 24 * 60 * 60
        case .week:
            return 7 * 24 * 60 * 60
        case .month:
            return 30 * 24 * 60 * 60
        }
    }
}

// Mark - LoadState

enum LoadState {
    case loading
    case loaded
    case empty
    case error(String)
}

// Mark - MagnitudeLevel

enum MagnitudeLevel: Int {
    case weak
    case moderate
    case strong
    
    init(magnitude: Double) {
        switch magnitude {
        case ..<4.5:
            self = .weak
        case 4.5..<6.0:
            self = .moderate
        default:
            self = .strong
        }
    }
    
    var color: UIColor {
        switch self {
        case .weak:
            return .systemYellow
        case .moderate:
            return .systemOrange
        case .strong:
            return .systemRed
        }
    }
}
