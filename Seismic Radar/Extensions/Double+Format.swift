//
//  Double+Format.swift
//  Seismic Radar
//
//  Created by Фариза on 18.12.2026.
//

import Foundation

extension Double {

    var oneDecimal: String {
        String(format: "%.1f", self)
    }
}
