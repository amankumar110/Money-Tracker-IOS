//
//  TwoColumnCell.swift
//  MoneyTracker
//
//  Created by Aman Talreja on 01/03/2026.
//

import UIKit

class TwoColumnCell: UITableViewCell {
    
    
    @IBOutlet weak var transactionTitleLabel: UILabel!
    @IBOutlet weak var transactionAmountLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
