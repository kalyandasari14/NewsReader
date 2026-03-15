//
//  ContentView.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI
import SwiftData

struct NewsContentView: View {
    @State private var articleViewModel = NewsViewModel()
    var body: some View {
        NavigationStack{
            Group{
                if articleViewModel.isLoading{
                    ProgressView("Loading, Please wait a while")
                }else if let error = articleViewModel.errorMessage{
                  Image(systemName: "wifi.slash")
                        .font(.title)
                        .foregroundStyle(.red)
                    
                    Text(error)
                    
                    Button("Retry"){
                        Task{await articleViewModel.fetchNewsdata()}
                    }
                }else if articleViewModel.articles.isEmpty{
                    ContentUnavailableView("Sorry there are no articles",systemImage: "newspaper" , description: Text("check back later to see the new articles"))
                }else{
                    List{
                        ForEach(articleViewModel.articles){article in
                            NavigationLink(value: article){
                               ArticleRowView(article: article)
                            }
                        }
                            
                        }.navigationDestination(for: Article.self){article in
                            NewsView(articles: article)
                    }
                }
            }.navigationTitle("Top Headlines")
        }.onAppear{
            Task{await articleViewModel.fetchNewsdata()}
        }
            }
}

#Preview {
    NewsContentView()
        .modelContainer(for: SavedArticle.self, inMemory: true)
}
