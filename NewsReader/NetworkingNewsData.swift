//
//  NetworkingNews.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import Foundation
import Observation

@Observable
class NewsViewModel{
    
    var articles: [Article] = []
    var isLoading = false
    var errorMessage: String? = nil
    private var personalToken = "ce3599d84f674321ae2a938871a9c219"
    func fetchNewsdata() async {
        isLoading = true
        errorMessage = nil
        
        guard let url = URL(string: "https://newsapi.org/v2/top-headlines?country=us") else{
            isLoading = false
            errorMessage = "Invalid Url"
            return
        }
        
        var request = URLRequest(url: url)
        request.setValue(personalToken, forHTTPHeaderField: "X-Api-Key")
        
        do{
            let(data,_) = try await URLSession.shared.data(for: request)
            
            articles = try JSONDecoder().decode(NewsResponse.self, from: data).articles
        }
        catch{
            print("Error: \(error)")
            isLoading = false
        }
        isLoading = false
    }
}
