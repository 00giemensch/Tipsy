//
//  CalculateViewController.swift
//  Tipsy
//
//  Created by Ilnur on 28.07.2025.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class CalculateViewController: UIViewController {
    
    @IBOutlet weak var billTextField: UITextField!
    @IBOutlet weak var zeroPtcButton: UIButton!
    @IBOutlet weak var tenPctButton: UIButton!
    @IBOutlet weak var twentyPctButton: UIButton!
    @IBOutlet weak var splitNumberLabel: UILabel!
    @IBOutlet weak var stepper: UIStepper!
    
    let zero = 0
    let ten = 0.1
    let twenty = 0.2
    
    var currentTip = 0.0
    
    // tip
    @IBAction func tipChanged(_ sender: UIButton) {
        zeroPtcButton.isSelected = false
        tenPctButton.isSelected = false
        twentyPctButton.isSelected = false
        
        sender.isSelected = true
    }
    
    // stepper
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        let stepper = Int(stepper.value)
        splitNumberLabel.text = "\(stepper)"
    }
    
    
    // calculate
    @IBAction func calculatePressed(_ sender: UIButton) {
        
        
        if zeroPtcButton.isSelected == true {
            currentTip = Double(zero)
        }
        if tenPctButton.isSelected == true {
            currentTip = ten
        }
        if twentyPctButton.isSelected == true {
            currentTip = twenty
        }
        
        if let text = Double(billTextField.text ?? "") {
            let result = String(format: "%.2f", (text + (text * currentTip)) / stepper.value)
            
            // Добавление презентера программно
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            
            if let secondVC = storyboard.instantiateViewController(withIdentifier: "ResultsViewController") as? ResultsViewController {
                secondVC.resultText = result
                secondVC.chooseSplit = String(Int(stepper.value))
                secondVC.tip = String(Int(currentTip*100))
                present(secondVC, animated: true, completion: nil)
            } else {
                print("Ошибка: введено не число")
            }
        }
        
                
    }
    


}



