//
//  ResultsViewController.swift
//  Tipsy
//
//  Created by Ilnur on 28.07.2025.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import UIKit

class ResultsViewController: UIViewController {

    
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var settingsLabel: UILabel!
    
    var resultText: String?
    var chooseSplit: String?
    var tip: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        totalLabel.text = resultText
        settingsLabel.text = "Split between \(chooseSplit!) people, with \(tip!)% tip"
    }
 

    @IBAction func recalculatePressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
    
    
    
}
