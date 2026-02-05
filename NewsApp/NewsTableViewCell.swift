//
//  NewsTableViewCell.swift
//  NewsApp
//
//  Created by Parwej on 05/12/25.
//

import UIKit

class NewsTableViewCell: UITableViewCell {

    @IBOutlet weak var NewsName: UILabel!
    @IBOutlet weak var NewsImages: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()

        NewsImages.layer.cornerRadius = 15
        NewsImages.layer.borderWidth = 2
        NewsImages.layer.borderColor = UIColor.black.cgColor
        NewsImages.clipsToBounds = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
