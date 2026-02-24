# Daily Health Tracker

A Flutter application built with **GetX** (state management, routing, dependency injection) following the **MVC architecture**. The app showcases Google Sign-In, REST API integration, graph visualization, lazy loading, countdown timer, dark mode, and UI animations.

---

## Features

| Feature | Description |
|---|---|
| **Google Login** | Sign in with Google via `google_sign_in`. Profile pic, name & email shown on dashboard. |
| **MVC + GetX** | Clean separation — `models/`, `views/`, `controllers/`, `services/`, `routes/`, `widgets/`, `utils/`. GetX for state, navigation & DI. |
| **REST API** | Fetches activity logs from [JSONPlaceholder](https://jsonplaceholder.typicode.com/posts). |
| **Graph Page** | 7-day step bar chart using `fl_chart` with summary stats. |
| **Lazy Loading** | Infinite scroll pagination for activity logs (10 items/page). |
| **Countdown Timer** | 10-minute countdown for next walk reminder with start/pause/reset. |
| **Animations** | Fade-in + slide on cards, scale-on-press buttons via custom widgets. |
| **Dark Mode** | Toggle dark/light theme from the dashboard app bar. |
| **Unit Tests** | Model tests for `StepDataModel` and `ActivityLogModel`. |

---

## Folder Structure

```
lib/
├── controllers/         # GetX controllers
│   ├── auth_controller.dart
│   ├── activity_log_controller.dart
│   ├── graph_controller.dart
│   ├── timer_controller.dart
│   └── theme_controller.dart
├── models/              # Data models
│   ├── user_model.dart
│   ├── activity_log_model.dart
│   └── step_data_model.dart
├── routes/              # GetX routing
│   ├── app_routes.dart
│   └── app_pages.dart
├── services/            # External service integrations
│   ├── auth_service.dart
│   └── api_service.dart
├── utils/               # Theme & helpers
│   ├── app_theme.dart
│   └── helpers.dart
├── views/               # UI screens
│   ├── login_view.dart
│   ├── dashboard_view.dart
│   ├── graph_view.dart
│   ├── activity_logs_view.dart
│   └── timer_view.dart
├── widgets/             # Reusable UI components
│   ├── fade_in_widget.dart
│   ├── scale_button.dart
│   ├── activity_log_card.dart
│   └── countdown_timer_widget.dart
└── main.dart            # App entry point
```

---

## Setup Instructions

### Prerequisites
- Flutter SDK **3.10+**
- Dart **3.10+**
- Android Studio / VS Code with Flutter extension
- A Google Cloud project with **OAuth 2.0 Client ID** configured for Google Sign-In (see below)

### 1. Clone the repository
```bash
git clone https://github.com/Dikshant005/daily_health_tracker.git
cd daily_health_tracker
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Configure Google Sign-In

**Android:**
1. Go to [Google Cloud Console](https://console.cloud.google.com/) → APIs & Services → Credentials.
2. Create an **OAuth 2.0 Client ID** for Android.
3. Use the package name `com.example.daily_health_tracker`.
4. Get your SHA-1 fingerprint:
   ```bash
   cd android && ./gradlew signingReport
   ```
5. Download `google-services.json` and place it in `android/app/`.

**iOS:**
1. Create an OAuth Client ID for iOS in Google Cloud Console.
2. Add the reversed client ID to `ios/Runner/Info.plist` under URL schemes.

### 4. Run the app
```bash
flutter run
```

### 5. Run tests
```bash
flutter test
```

---

## APIs Used

| API | URL | Purpose |
|---|---|---|
| JSONPlaceholder | `https://jsonplaceholder.typicode.com/posts` | Activity log data (paginated) |
| Mock Step Data | Local `StepDataModel.mockWeekData()` | 7-day step chart |

---

## Tech Stack

- **Flutter** 3.10+
- **GetX** – State management, routing, dependency injection
- **fl_chart** – Bar chart for step data
- **google_sign_in** – Google authentication
- **http** – REST API client
- **cached_network_image** – Profile picture caching
- **shimmer** – Loading skeleton placeholders

---

## App Screens

1. **Login** – Google Sign-In with animated UI
2. **Dashboard** – User profile, countdown timer, quick nav cards
3. **Steps Graph** – 7-day bar chart with stats
4. **Activity Logs** – Infinite scroll list with pull-to-refresh
5. **Timer** – Full-screen countdown timer with controls
