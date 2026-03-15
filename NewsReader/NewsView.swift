//
//  NewsView.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI

struct NewsView: View {
    var articles: Article
    var body: some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 12){
                if let imageURL = articles.urlToImage{
                    AsyncImage(url: URL(string: imageURL)){phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)
                                .clipped()
                        default:
                            Color.gray.frame(height: 220)
                        }
                    }
                    
                }
                VStack(alignment: .leading,spacing: 12){
                    Text(articles.title)
                        .font(.title2).bold()
                    Text(articles.source.name)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(articles.author ?? "Unknown Author")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(articles.publishedAt ?? "")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        Divider()
                    Text(articles.description ?? "No description")
                    Text(articles.content ?? "No Content")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                    
                    Link("Read Full Article", destination: URL(string: articles.url)!)
                         
                }.padding()
            }
        }.navigationTitle("Article")
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NewsView(articles: Article(title: "Breaking News", url: "https://claude.ai/chat/b57940f9-5521-40f6-8c5b-144bf87ddbb9", source: Article.Source(name: "")))
}
