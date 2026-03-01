//
//  MoneyData.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 24/02/2026.
//

import UIKit

struct MoneyData : Codable {
    
    var spendingLimit: Double
    
    var transactions: [Transaction] = []
    
    init(spendingLimit: Double, transactions: [Transaction]) {
        self.spendingLimit = spendingLimit
        self.transactions = transactions
    }
    
    var totalSpent: Double {
        return transactions.reduce(0) {(sum, transaction) in
            return sum + transaction.amount
        }
    }
    
    var totalLeft: Double {
        return spendingLimit - totalSpent
    }
    
    mutating func addTransaction(_ transaction: Transaction) {
        transactions.insert(transaction, at: 0)
        
    }

}
