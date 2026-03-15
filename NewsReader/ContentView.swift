//
//  ContentView.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {      // ← NavigationStack here
                NewsContentView()
            }
            .tabItem {
                Label("Headlines", systemImage: "newspaper")
            }

            NavigationStack {      // ← NavigationStack here
                SavedArticlesView()
            }
            .tabItem {
                Label("Saved", systemImage: "heart.fill")
            }
        }
    }
}

#Preview {
    ContentView()
}
