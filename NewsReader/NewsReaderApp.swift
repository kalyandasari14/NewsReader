//
//  NewsReaderApp.swift
//  NewsReader
//
//  Created by kalyan on 3/15/26.
//

import SwiftUI
import SwiftData

@main
struct NewsReaderApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: SavedArticle.self)
    }
}
