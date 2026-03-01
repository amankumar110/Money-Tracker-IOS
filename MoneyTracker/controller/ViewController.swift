//
//  ViewController.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 24/02/2026.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var spendingLimitContainer: UIStackView!
    @IBOutlet weak var inputSpendingLimit: UITextField!
    @IBOutlet weak var ControlSpendingTenure: UISegmentedControl!
    @IBOutlet weak var btnSubmit: UIButton!
    
    var spendingLimit: Double!
    
    var moneyBrain = MoneyBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        btnSubmit.isUserInteractionEnabled = false
        btnSubmit.layer.opacity = 0.5
        inputSpendingLimit.delegate = self
        
        moneyBrain.loadMoneyData()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        print("SL1 \(moneyBrain.getMoneyData().spendingLimit)")
        
        if moneyBrain.getMoneyData().spendingLimit > 0.00 {
            performSegue(withIdentifier: "segue_main_to_money_tracker", sender: self)
        }
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        if let safeLimit = Double(textField.text!) {
            spendingLimit = safeLimit
            textField.text = ""
            textField.placeholder = String(format: "$ %.2f", spendingLimit)
            btnSubmit.isUserInteractionEnabled = true
            btnSubmit.layer.opacity = 1.0
        }
        
        return false
    }
    
    @IBAction func spendingLimitChanged(_ sender: UITextField) {
        
        if let safeLimit = Double(sender.text!) {
            spendingLimit = safeLimit
            sender.text = String(format: "$ %.2f", spendingLimit)
            btnSubmit.isUserInteractionEnabled = true
            btnSubmit.layer.opacity = 1.0
        } else {
        }
    }
    
    @IBAction func spendingTenureChanged(_ sender: UISegmentedControl) {
    }
    
    @IBAction func formSubmitted(_ sender: UIButton) {
        moneyBrain.setSpendingLimit(spendingLimit)
        moneyBrain.saveMoneyData()
        performSegue(withIdentifier: "segue_main_to_money_tracker", sender: self)
    }
    
}

