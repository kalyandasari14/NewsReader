//
//  ArticleRowView.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI
import SwiftData

struct ArticleRowView: View {
    var article : Article
    
    @Environment(\.modelContext) var context
    @Query var savedArticles: [SavedArticle]
    
    var isSaved: Bool{
        savedArticles.contains{$0.url == article.url}
    }
    
    
    var body: some View {
        HStack(spacing: 12){
            if let imageURL = article.urlToImage{
                AsyncImage(url: URL(string: imageURL)){phase in
                    switch phase {
                    case .success(let image):
                       image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    default:
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 80,height: 80)
                            .overlay{
                                Image(systemName: "newspaper")
                                    .foregroundStyle(.gray)
                            }
                  
                    }
                    
                }
                
            }
            
            VStack(alignment: .leading, spacing: 4){
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(article.source.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                if let date = article.publishedAt{
                    Text(date.prefix(10))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            
            Image(systemName: isSaved ? "heart.fill" : "heart")
                .foregroundStyle(isSaved ? .red : .gray)
                .font(.title2)
                .simultaneousGesture(TapGesture().onEnded {
                    toggleSave()
                })
        }
    }
    
    private func toggleSave(){
        
        if let saved = savedArticles.first(where: {$0.url == article.url}){
            context.delete(saved)
        } else{
            
            let saved = SavedArticle(
                        title: article.title,
                        url: article.url,
                        urlToImage: article.urlToImage,
                        sourceName: article.source.name,
                        savedAt: Date()
                    )
                        context.insert(saved)
        }
        
    }
}

#Preview {
    ArticleRowView(article: Article(
        title: "Breaking News",
        url: "https://example.com",
        source: Article.Source(name: "BBC News")
    ))
    .modelContainer(for: SavedArticle.self, inMemory: true)
}
