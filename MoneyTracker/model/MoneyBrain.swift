//
//  MoneyBrain.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 24/02/2026.
//

import UIKit

struct MoneyBrain {
    
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    private var moneyData : MoneyData!
    
    private var dataFilePath: URL {
        // This finds the "safe" folder for your app's data
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0].appendingPathComponent("MoneyData.json")
        // Note: It's common to use .plist or .json here
    }
    
    init() {
        self.moneyData = MoneyData(spendingLimit: 0.00, transactions: [])
    }
    
    mutating func loadMoneyData() -> Void {
        do {
            decoder.keyDecodingStrategy = .useDefaultKeys
            let data = try Data(contentsOf: dataFilePath)
            moneyData = try decoder.decode(MoneyData.self, from: data)
        } catch {
            moneyData = MoneyData(spendingLimit: 0, transactions: [])
        }
    }
    
    func saveMoneyData() -> Void {
        encoder.outputFormatting = .prettyPrinted
        let encodedData = try? encoder.encode(moneyData)
        do {
            try encodedData?.write(to: dataFilePath)
        } catch {
            print("Error Writing Operation.")
        }
    }
    
    mutating func addTransaction(transaction: Transaction) -> Void {
        moneyData.addTransaction(transaction)
        saveMoneyData()
    }

    
    mutating func setSpendingLimit(_ amount: Double) -> Void {
        moneyData.spendingLimit = amount
        saveMoneyData()
    }
    
    func getMoneyData() -> MoneyData {
        return moneyData
    }
    
}
