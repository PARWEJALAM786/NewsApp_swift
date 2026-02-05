//
//  NewsWebPageViewController.swift
//  NewsApp
//
//  Created by Parwej on 05/12/25.
//

import UIKit
import WebKit

class NewsWebPageViewController: UIViewController,WKUIDelegate, WKNavigationDelegate {

    var newsURL: String?
    @IBOutlet weak var WebLoader: UIActivityIndicatorView!
    @IBOutlet weak var MyWebView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        MyWebView.navigationDelegate = self
        
        if let urlString = newsURL, let url = URL(string: urlString) {
                 let request = URLRequest(url: url)
            WebLoader.startAnimating()
            MyWebView.load(request)
             }
        
     
    }
    
    
    // loading Start
       func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
           WebLoader.startAnimating()
       }
       // loading Stop
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        WebLoader.stopAnimating()
       }
       
    // loading Fail le liye
       func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
           WebLoader.stopAnimating()
       }
   }

    


