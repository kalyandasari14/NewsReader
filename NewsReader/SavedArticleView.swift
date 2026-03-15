//
//  SavedArticleView.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI
import SwiftData

struct SavedArticlesView: View {
    @Query var savedArticles: [SavedArticle]
    @Environment(\.modelContext) var context

    var body: some View {
            Group {
                if savedArticles.isEmpty {
                    ContentUnavailableView(
                        "No Saved Articles",
                        systemImage: "heart",
                        description: Text("Tap the heart on any article to save it")
                    )
                } else {
                    List {
                        ForEach(savedArticles) { article in
                            HStack(spacing: 12) {
                                // Thumbnail
                                if let imageURL = article.urlToImage {
                                    AsyncImage(url: URL(string: imageURL)) { phase in
                                        switch phase {
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 60, height: 60)
                                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                        default:
                                            RoundedRectangle(cornerRadius: 8)
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 60, height: 60)
                                        }
                                    }
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(article.title)
                                        .font(.headline)
                                        .lineLimit(2)
                                    Text(article.sourceName)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .onDelete(perform: deleteArticle)
                    }
                }
            }
            .navigationTitle("Saved")
        }

    private func deleteArticle(at offsets: IndexSet) {
        for index in offsets {
            context.delete(savedArticles[index])
        }
    }
}

#Preview {
    SavedArticlesView()
        .modelContainer(for: SavedArticle.self, inMemory: true)
}
