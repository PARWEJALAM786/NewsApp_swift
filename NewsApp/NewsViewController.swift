//
//  NewsViewController.swift
//  NewsApp
//
//  Created by Parwej on 05/12/25.
//

import UIKit

//    JSON DATA
//    {
//    "status": "success",
//    "totalResults": 50,
//    "nextPage": 2,
//    "results": [
//        {
//            "title": "US imposes new tariffs on Chinese goods",
//            "link": "https://example.com/news1",
//            "keywords": ["US","tariffs","China"],
//            "creator": ["John Doe"],
//            "video_url": null,
//            "description": "The US government has announced tariffs on ...",
//            "content": "Full article content here...",
//            "pubDate": "2025-12-05 10:00:00",
//            "image_url": "https://example.com/image1.jpg",
//            "source_id": "cnn",
//            "country": ["us"],
//            "category": ["business","politics"],
//            "language": "en"
//        },
//        {
//            "title": "Another news article...",
//            "link": "...",
//            ...
//        }
//    ]
//}

class NewsViewController: UIViewController {

    @IBOutlet weak var newsTableView: UITableView!
    

    
      var channelsArray: [[String:String]] = [
            ["name":"CNN",
             "logo":"https://logo.clearbit.com/cnn.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=cnn"],

            ["name":"BBC",
             "logo":"https://logo.clearbit.com/bbc.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=bbc"],

            ["name":"Fox News",
             "logo":"https://logo.clearbit.com/foxnews.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=fox news"],

            ["name":"Al Jazeera",
             "logo":"https://logo.clearbit.com/aljazeera.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=al jazeera"],

            ["name":"The Guardian",
             "logo":"https://logo.clearbit.com/guardian.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=guardian"],

            ["name":"NBC News",
             "logo":"https://logo.clearbit.com/nbcnews.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=nbc news"],

            ["name":"Reuters",
             "logo":"https://logo.clearbit.com/reuters.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=reuters"],

            ["name":"Bloomberg",
             "logo":"https://logo.clearbit.com/bloomberg.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=bloomberg"],

            ["name":"ABC News",
             "logo":"https://logo.clearbit.com/abcnews.go.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=abc news"],

            ["name":"The New York Times",
             "logo":"https://logo.clearbit.com/nytimes.com",
             "apiURL":"https://newsdata.io/api/1/latest?apikey=pub_cc30761657f749e5a89f6d80992b966d&q=new york times"]
        ]
    
      override func viewDidLoad() {
          super.viewDidLoad()
          
          newsTableView.delegate = self
          newsTableView.dataSource = self
      }
  }

  extension NewsViewController: UITableViewDelegate, UITableViewDataSource {
      
      func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
          return 100
      }
      
      func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { return channelsArray.count
      }
      
      func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
          
          let cell = tableView.dequeueReusableCell(withIdentifier: "newsTableCell", for: indexPath) as! NewsTableViewCell
          
          let channel = channelsArray[indexPath.row]
              cell.NewsName.text = channel["name"]
          
          
          // logo load  from Url
          if let logoStr = channel["logo"], let url = URL(string: logoStr) {
              DispatchQueue.global().async {
                  if let data = try? Data(contentsOf: url), let img = UIImage(data: data) {
                      DispatchQueue.main.async { cell.NewsImages.image = img }
                  }
              }
          }
          return cell
      }
      
      
      
      func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          tableView.deselectRow(at: indexPath, animated: true)
          
          let storyboard = UIStoryboard(name: "Main", bundle: nil)
          
          if let detailsVC = storyboard.instantiateViewController(withIdentifier: "NewsDetailsViewController") as? NewsDetailsViewController {
              
              detailsVC.channelAPIURL = channelsArray[indexPath.row]["apiURL"]
              
              self.navigationController?.pushViewController(detailsVC, animated: true)
          }
      }
  }
