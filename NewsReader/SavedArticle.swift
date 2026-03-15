//
//  SavedArticle.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import Foundation
import SwiftData


@Model

class SavedArticle{
    var title: String
        var url: String
        var urlToImage: String?
        var sourceName: String
        var savedAt: Date
    
    init(title: String, url: String, urlToImage: String? = nil, sourceName: String, savedAt: Date) {
        self.title = title
        self.url = url
        self.urlToImage = urlToImage
        self.sourceName = sourceName
        self.savedAt = savedAt
    }
}
