# News Reader 📰

A SwiftUI news app that fetches live top headlines and allows 
users to save favourite articles for offline reading.

## Screenshots
<!-- Add simulator screenshots here -->

## Features
- Browse live top US headlines fetched from NewsAPI
- Thumbnail images for each article
- Tap any article to read the full summary
- Open full article in Safari with one tap
- Save favourite articles with a heart button
- Saved articles persist between app launches
- Swipe to delete saved articles
- Loading, error, and empty states throughout

## Tech Stack
- SwiftUI
- async/await networking
- URLSession
- JSONDecoder with Decodable structs
- SwiftData for local persistence
- AsyncImage for article thumbnails
- MVVM architecture
- Observable macro
- TabView with two screens

## Architecture
```
NewsViewModel       → fetches articles from NewsAPI
NewsContentView     → displays live headlines list
ArticleRowView      → custom row with thumbnail + heart button
NewsView            → article detail with full content
SavedArticlesView   → displays locally saved articles
SavedArticle        → SwiftData model for persistence
Article             → Decodable model for API response
```

## API
Built using NewsAPI:
```
GET https://newsapi.org/v2/top-headlines?country=us
```
Requires a free API key from newsapi.org

## Setup
1. Clone the repo
2. Get a free API key from newsapi.org
3. Add your key to NewsViewModel:
   private let apiKey = "YOUR_API_KEY_HERE"
4. Run in Xcode

## Requirements
- iOS 17+
- Xcode 15+
- Free NewsAPI key
