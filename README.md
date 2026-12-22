# News App

A modern, responsive cross-platform News Application built with **Flutter** and powered by **NewsAPI**. It features a clean, minimal UI with full **Dark/Light Theme** support, **English/Arabic Localization** (with dynamic RTL/LTR switching), category-based news browsing, and real-time debounced search.

## Features

- **Splash Screen:** Animated splash screen (`animate_do`) that automatically adapts to the active theme.
- **Categories Browsing:** Browse news across 7 categories (General, Business, Sports, Technology, Entertainment, Health, Science) with alternating card layouts.
- **Sources & Articles:** Dynamically fetches news sources per category via NewsAPI with scrollable tabs and retry error handling.
- **Article Preview & In-App Browser:** Tapping any article opens a modal bottom sheet previewing the content, with a button to read the full article inside the app using `url_launcher`.
- **Real-Time Search (Debounced):** Live search screen with a 500ms debounce timer to minimize unnecessary API calls.
- **Relative Time Formatting:** Displays publication times nicely (e.g., *15 minutes ago*, *منذ 15 دقيقة*) using `timeago`.
- **Theme Switching:** Instant switching between **Dark Mode** and **Light Mode** from the side drawer using `Provider`.
- **Localization (EN / AR):** Full support for **English** and **Arabic**, including instant layout direction updates (LTR ↔ RTL).

## Tech Stack & Packages

- **Framework:** Flutter & Dart
- **State Management:** `provider`
- **Networking:** `http` (REST API integration with NewsAPI)
- **UI & Utilities:**
    - `animate_do` (Splash animations)
    - `timeago` (Relative timestamps in EN & AR)
    - `url_launcher` (Opening full articles in an in-app WebView)
    - `flutter_localizations` (Built-in locale & RTL/LTR support)

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/abdulrahmanmohammedd/news_app.git](https://github.com/abdulrahmanmohammedd/news_app.git)
   cd news_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Add your NewsAPI key:**
    - Sign up for a free API key at [NewsAPI.org](https://newsapi.org/).
    - Open `lib/api/api_manager.dart` and replace `'YOUR_API_KEY_HERE'` with your actual key.

4. **Run the app:**
   ```bash
   flutter run
   ```

## Author

**Abdelrahman Mohamed**
- GitHub: [@abdulrahmanmohammedd](https://github.com/abdulrahmanmohammedd)
- LinkedIn: [Abdelrahman Mohamed](https://www.linkedin.com/in/abdelrahman-mohamed-43392b367)