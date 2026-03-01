//
//  UIColor+EXT.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 24/02/2026.
//

import UIKit

extension UIColor {
    
    // MARK: - Backgrounds
    /// The main screen background color (#343A40)
    static let bgMain = UIColor(named: "colorBackground") ?? .black
    
    /// The surface color for cards and input fields (#212529)
    static let bgSurface = UIColor(named: "ColorBackgroundSurface") ?? .darkGray
    
    // MARK: - Accents & Status
    /// The primary brand mint green used for the chart and buttons (#B2F2BB)
    static let primaryAccent = UIColor(named: "colorPrimaryAccent") ?? .systemMint
    
    /// The coral red used for spending and warnings (#FF8787)
    static let warning = UIColor(named: "ColorWarning") ?? .systemRed
    
    // MARK: - Typography
    /// Pure white for main titles and balance amounts (#FFFFFF)
    static let textPrimary = UIColor(named: "ColorTextPrimary") ?? .white
    
    /// Sage grey for secondary labels and hints (#868E96)
    static let textSecondary = UIColor(named: "ColorTextSecondary") ?? .lightGray
    
    static let bgSurface20 = UIColor(named: "colorBackgroundSurface20") ?? .darkGray
}
