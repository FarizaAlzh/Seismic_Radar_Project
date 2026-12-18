//
//  Earthquake+Display.swift
//  Seismic Radar
//
//  Created by Фариза on 16.12.2026.
//

import Foundation
import CoreLocation

extension Earthquake {
    
    // MARK: - basic values
    
    var magnitude: Double {
        properties.magnitude ?? 0
    }
    
    var placeName: String {
        properties.place ?? "Unknown place"
    }
    
    var date: Date {
        Date(timeIntervalSince1970: Double(properties.time) / 1000)
    }
    
    var hasTsunami: Bool {
        properties.tsunami == 1
    }
    
    var isReviewed: Bool {
        properties.status == "reviewed"
    }
    
    // MARK: - coordinates
    
    var longitude: Double {
        coordinate(at: 0)
    }

    var latitude: Double {
        coordinate(at: 1)
    }

    var depth: Double {
        coordinate(at: 2)
    }
    
    private func coordinate(at index: Int) -> Double {
        guard index < geometry.coordinates.count else { return 0 }
        return geometry.coordinates[index]
    }

    // MARK: - formatted text

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
    
    var magnitudeText: String {
        String(format: "%.1f", magnitude)
    }

    var depthText: String {
        "\(Int(depth)) km"
    }
    
    var dateText: String {
        date.formatted(date: .abbreviated, time: .shortened)
    }

    var pageURL: URL? {
        URL(string: properties.url)
    }
    
    // MARK: - Distance to Almaty

    private static let almaty = CLLocation(latitude: 43.238, longitude: 76.889)

    var distanceToAlmatyKm: Int {
        let location = CLLocation(latitude: latitude, longitude: longitude)
        return Int(location.distance(from: Self.almaty) / 1000)
    }

    var distanceToAlmatyText: String {
        "≈ \(distanceToAlmatyKm) km"
    }
}

