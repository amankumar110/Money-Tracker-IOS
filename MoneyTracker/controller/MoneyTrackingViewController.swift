//
//  MoneyTrackingViewController.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 25/02/2026.
//

import UIKit

class MoneyTrackingViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    

    @IBOutlet weak var balanceChartView: BalanceChartView!
    @IBOutlet weak var moneySpentLabel: UILabel!
    @IBOutlet weak var spendingLimitLabel: UILabel!
    @IBOutlet weak var transactionTitleInput: UITextField!
    @IBOutlet weak var transactionAmountInput: UITextField!
    @IBOutlet weak var buttonAddTransaction: UIButton!
    @IBOutlet weak var transactionsTableView: UITableView!
    
    
    var moneyBrain = MoneyBrain()
    
    var transaction : Transaction!
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        moneyBrain.getMoneyData().transactions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        print(moneyBrain.getMoneyData().transactions)
        
        let twoCollCell = tableView.dequeueReusableCell(withIdentifier: "TwoColumnCell", for: indexPath) as! TwoColumnCell
        twoCollCell.transactionAmountLabel.text = String(format: "$ %.2f", moneyBrain.getMoneyData().transactions[indexPath.row].amount)
        twoCollCell.transactionTitleLabel.text = moneyBrain.getMoneyData().transactions[indexPath.row].title
        return twoCollCell
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        transactionsTableView.delegate = self
        transactionsTableView.dataSource = self
        
        refreshProgress()
        
        // Add targets to both text fields
        transactionTitleInput.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        transactionAmountInput.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        updateButtonState(isValid: false)
        transaction = Transaction(amount: 0.00, time: Date(), title: "")
    }
    
    func refreshProgress() {
        
        moneyBrain.loadMoneyData()
        let totalSpent = moneyBrain.getMoneyData().totalSpent
        let spendingLimit: Double = moneyBrain.getMoneyData().spendingLimit
        
        print("SL: \(spendingLimit), TS: \(totalSpent)")
        
        let spentRatio = totalSpent / spendingLimit
        balanceChartView.setProgress(Double(spentRatio))
        moneySpentLabel.text = String(format: "$%.2f LEFT", spendingLimit - totalSpent)
        spendingLimitLabel.text = String(format: "of $%.2f Budget", spendingLimit)
        
        transactionsTableView.reloadData()
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        let title = transactionTitleInput.text ?? ""
        let amountText = transactionAmountInput.text ?? ""
        
        // Immediate validation logic
        let isTitleValid = !title.isEmpty
        let isAmountValid = Double(amountText) != nil
        
        updateButtonState(isValid: isTitleValid && isAmountValid)
    }

    func updateButtonState(isValid: Bool) {
        buttonAddTransaction.layer.opacity = isValid ? 1.0 : 0.5
        buttonAddTransaction.isEnabled = isValid
    }
    
    @IBAction func AddTransactionPressed(_ sender: UIButton) {
        transaction.amount = Double(transactionAmountInput.text!)!
        transaction.title = transactionTitleInput.text!
        transaction.time = Date()
        moneyBrain.addTransaction(transaction: transaction)
        refreshProgress()
    }
    
}
