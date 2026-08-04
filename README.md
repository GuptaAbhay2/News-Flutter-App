# NEWS APP - Flutter Application

A high-performance, feature-rich Flutter application that fetches real-time news articles from [NewsAPI](https://newsapi.org/) and presents them in a modern, intuitive Material 3 interface.
---

##  Features

* 📰 **Category Navigation**: Browse news across multiple categories (*General, Technology, Business, Sports, Science, Health, Entertainment*).
* 🔄 **Pagination (Infinite Scroll)**: Dynamic pagination mechanism fetching more news as the user scrolls to the bottom.
* 🔁 **Pull-to-Refresh**: Seamless user gesture to reset and re-fetch top headlines.
* 🌐 **Full Article Integration**: In-app detail view with an option to open full source articles in an external browser via `url_launcher`.
* ⚠️ **Graceful Error & Fallback Handling**: Informative loading spinners, error indicators for network issues, and fallback mechanisms.
* 🔍 **Keyword Search**: Instant global search across thousands of news sources using NewsAPI's `/v2/everything` endpoint.
* 🔖 **Article Bookmarking**: Save articles to local state for quick offline reference via a dedicated `BookmarkProvider`.
* 🎨 **Material 3 & Collapsible UI**: Custom sliver app bars, category chips, sleek typography via `google_fonts`, and modern card layouts.

---

## 🛠️ Tech Stack & Architecture

### Tech Stack
| Technology / Library | Purpose |
| :--- | :--- |
| **Flutter SDK** | Cross-platform UI toolkit |
| **Provider** |  state management  |
| **http** | RESTful API consumption |
| **cached_network_image** | Image caching for fluid scrolling performance |
| **url_launcher** | Launching external article links in browser |
| **google_fonts** | Custom typography integration (`Poppins`) |


```

lib/
├── models/
│   └── article.dart          # Article JSON Data Model & Factory
├── services/
│   └── api_service.dart      # HTTP REST Client & NewsAPI endpoints
├── providers/
│   ├── news_provider.dart    # Manages news fetching, search & pagination state
│   └── bookmark_provider.dart# Handles bookmarked articles state
├── screens/
│   ├── home_screen.dart      # Main dashboard with category pills
│   ├── article_screen.dart   # Detail view with SliverAppBar
│   ├── search_screen.dart    # Real-time search page
│   └── bookmarks_screen.dart # Saved articles page
└── main.dart                 # MultiProvider setup & Material App theme

```

---


## 📋 Prerequisites

Before running this project, ensure you have:
* **Flutter SDK**: `>=3.0.0`
* **Dart SDK**: `>=3.0.0`
* **NewsAPI Key**: Get a free API key at [NewsAPI.org](https://newsapi.org/).

---

## ⚙️ Setup & Running Instructions

### 1. Clone the Repository
```bash
git clone [https://github.com/your-username/flutter-news-app.git](https://github.com/your-username/flutter-news-app.git)
cd flutter-news-app

```

### 2. Install Dependencies

Run the following command in your terminal:

```bash
flutter pub get

```

### 3. Add Your API Key

Open `lib/services/api_service.dart` and insert your NewsAPI key:

```dart
static const String _apiKey = 'YOUR_NEWS_API_KEY';

```

### 4. Run the Application

Connect a device/emulator and execute:

```bash
flutter run
```
## 📄 License

This project is open-source and created for technical assessment submission purposes.
