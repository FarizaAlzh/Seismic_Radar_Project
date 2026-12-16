//
//  ViewController.swift
//  Seismic Radar
//
//  Created by Фариза on 14.12.2026.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        print(SortOrder.time.apiValue)                 // time
        print(Period.week.timeInterval)                // 604800.0
        print(MagnitudeLevel(magnitude: 6.2))          // strong
        print(SortOrder(rawValue: 0) as Any) 
        // Do any additional setup after loading the view.
    }


}

