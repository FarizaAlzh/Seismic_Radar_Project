//
//  Earthquake.swift
//  Seismic Radar
//
//  Created by Фариза on 16.12.2026.
//

/*
 "features": [
   {
     "type": "Feature",
     "properties": {
       "mag": 2,
       "place": "65 km W of Nanwalek, Alaska",
       "time": 1767311808809,
       "updated": 1781552462300,
       "tz": null,
       "url": "https://earthquake.usgs.gov/earthquakes/eventpage/ak2026abvqdi",
       "detail": "https://earthquake.usgs.gov/fdsnws/event/1/query?eventid=ak2026abvqdi&format=geojson",
       "felt": null,
       "cdi": null,
       "mmi": null,
       "alert": null,
       "status": "reviewed",
       "tsunami": 0,
       "sig": 62,
       "net": "ak",
       "code": "2026abvqdi",
       "ids": ",ak2026abvqdi,",
       "sources": ",ak,",
       "types": ",origin,phase-data,",
       "nst": 34,
       "dmin": 0.2,
       "rms": 0.6,
       "gap": 84,
       "magType": "ml",
       "type": "earthquake",
       "title": "M 2.0 - 65 km W of Nanwalek, Alaska"
     },
     "geometry": {
       "type": "Point",
       "coordinates": [-153.064, 59.336, 93.9]
     },
     "id": "ak2026abvqdi"
   },
 */

import Foundation

// MARK: - QuakeResponse

struct QuakeResponse: Codable {
    let features: [Earthquake]
}

// MARK: - Earthquake

struct Earthquake: Codable {
    let id: String
    let properties: Properties
    let geometry: Geometry
}

// MARK: - Properties

struct Properties: Codable {
    let magnitude: Double?
    let place: String?
    let time: Int
    let tsunami: Int
    let status: String
    let url: String
    
    enum CodingKeys: String, CodingKey {
        case magnitude = "mag"
        case place
        case time
        case tsunami
        case status
        case url
    }
}

// MARK: - Geometry

struct Geometry: Codable {
    let coordinates: [Double]
}
