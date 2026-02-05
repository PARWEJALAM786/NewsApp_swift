//
//  NewsDetailsTableViewCell.swift
//  NewsApp
//
//  Created by Parwej on 05/12/25.
//

import UIKit

class NewsDetailsTableViewCell: UITableViewCell {

    @IBOutlet weak var thumbnailNews: UIImageView!
    @IBOutlet weak var descriptionNews: UILabel!
    @IBOutlet weak var titleNews: UILabel!
    
    @IBOutlet weak var Loader: UIActivityIndicatorView!
 
   
    override func awakeFromNib() {
        super.awakeFromNib()
        
        thumbnailNews.layer.cornerRadius = 15
        thumbnailNews.clipsToBounds = true
        thumbnailNews.layer.masksToBounds = true
        
        // Loader automatically hide when stopped
        Loader.hidesWhenStopped = true
        
        // loader ko stop
        Loader.stopAnimating()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        
        Loader.startAnimating()
      
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

}
