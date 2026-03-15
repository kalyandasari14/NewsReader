//
//  NewsData.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import Foundation



struct NewsResponse: Decodable,Hashable{
    let articles: [Article]
}

struct Article: Decodable,Hashable,Identifiable{
    var id = UUID()
    var author: String?
    var title: String
    var description: String?
    var url: String
    var urlToImage: String?
    var publishedAt: String?
    var content: String?
    var source: Source
    
    struct Source: Decodable,Hashable{
        var name: String
    }
    
    enum CodingKeys:String, CodingKey {
        case author
        case title
        case description
        case url
        case urlToImage
        case publishedAt
        case content
        case source
    }
    
}
