//
//  Transaction.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 24/02/2026.
//

import Foundation

struct Transaction : Codable  {
    
    init(amount: Double!, time: Date!, title: String!) {
        self.amount = amount
        self.time = time
        self.title = title
    }
    
    var amount: Double!
    var time: Date!
    var title: String!
}
