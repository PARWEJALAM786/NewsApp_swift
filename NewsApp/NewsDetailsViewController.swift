//
//  NewsDetailsViewController.swift
//  NewsApp
//
//  Created by Parwej on 05/12/25.
//

import UIKit
import WebKit


class NewsDetailsViewController: UIViewController,WKUIDelegate, WKNavigationDelegate {

    @IBOutlet weak var newsDetailsTableView: UITableView!

    
    
    var channelAPIURL: String?
     var newsArray: [[String:String]] = []

     override func viewDidLoad() {
         super.viewDidLoad()
 


         if let urlStr = channelAPIURL, let url = URL(string: urlStr) {

             URLSession.shared.dataTask(with: url) { data, _, error in

                 if error != nil
                 { print("Error:", error!);
                     return
                 }
                 if data == nil
                 {
                     print("Data nil hai");
                     return
                 }

                 do {
                     let json = try JSONSerialization.jsonObject(with: data!, options: []) as? [String: Any]


                     if let results = json?["results"] as? [[String: Any]], !results.isEmpty {

                         self.newsArray = results.map { item in
                             return [
                                 "title": item["title"] as? String ?? "",
                                 "description": item["description"] as? String ?? "",
                                 "image_url": item["image_url"] as? String ?? "",
                                 "link": item["link"] as? String ?? ""
                             ]
                         }
                         

                         DispatchQueue.main.async {
                             self.newsDetailsTableView.reloadData()
                         }

                     } else {
                         
                         let fallbackURL = URL(string:
                             "https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&country=in"
                         )!

                         URLSession.shared.dataTask(with: fallbackURL) { data, _, _ in
                             if let data = data {
                                 let fbJSON = try? JSONSerialization.jsonObject(with: data, options: []) as? [String:Any]
                                 let arr = fbJSON?["results"] as? [[String:Any]] ?? []

                                 self.newsArray = arr.map { item in
                                     return [
                                         "title": item["title"] as? String ?? "",
                                         "description": item["description"] as? String ?? "",
                                         "image_url": item["image_url"] as? String ?? "",
                                         "link": item["link"] as? String ?? ""
                                     ]
                                 }
                             }
                             DispatchQueue.main.async {
                                 self.newsDetailsTableView.reloadData()
                             }
                         }.resume()
                     }

                 } catch
                 {
                     print("JSON Parse Error:", error)
                 }

             }.resume()
         }
     }
 }


extension NewsDetailsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return newsArray.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "newsDetailsCell", for: indexPath) as! NewsDetailsTableViewCell
        
        let news = newsArray[indexPath.row]
        
        cell.titleNews.text = news["title"]
        cell.descriptionNews.text = news["description"]
        
        cell.Loader.startAnimating()
        
        // Load Image
        if let imgUrl = news["image_url"], let url = URL(string: imgUrl) {

            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url),
                   let image = UIImage(data: data) {
                    
                    DispatchQueue.main.async {
                        cell.thumbnailNews.image = image
                        
                        cell.Loader.stopAnimating()
                    }
                } else {
                    DispatchQueue.main.async {
                        cell.Loader.stopAnimating()
                    }
                }
            }

        } else {
          
            cell.Loader.stopAnimating()
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if let link = newsArray[indexPath.row]["link"], !link.isEmpty {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let webVC = storyboard.instantiateViewController(withIdentifier: "NewsWebPageViewController") as? NewsWebPageViewController {
                webVC.newsURL = link
                self.navigationController?.pushViewController(webVC, animated: true)
            }
        }
    }
}
