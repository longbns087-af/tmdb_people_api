# TMDB Popular People Flutter App

A Flutter app that shows popular people from The Movie Database (TMDB) API.

## Setup

### 1. Add your API credentials

Open `lib/constants/app_constants.dart` and replace the placeholders:

```dart
static const String apiKey = 'YOUR_API_KEY_HERE';
static const String readAccessToken = 'YOUR_READ_ACCESS_TOKEN_HERE';
```

With your actual TMDB credentials:
- **apiKey** → your TMDB API Key (e.g. `36646f04bef20979f185fedc0ae87f0a`)
- **readAccessToken** → your TMDB API Read Access Token (the long `eyJ...` JWT token)

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

## Project Structure

```
lib/
├── constants/
│   └── app_constants.dart       # API keys & base URLs (edit this!)
├── models/
│   ├── person_model.dart        # Person & PopularPeopleResponse models
│   └── person_detail_model.dart # PersonDetail model
├── services/
│   └── people_service.dart      # API calls (popular people + person detail)
├── screens/
│   ├── popular_people_screen.dart  # Main grid screen with pagination
│   └── person_detail_screen.dart   # Detail screen with biography, stats
├── widgets/
│   ├── person_card.dart         # Grid card widget
│   └── shimmer_card.dart        # Loading skeleton widget
└── main.dart                    # App entry point
```

## Features

- 🎬 Browse popular people from TMDB
- 📄 Paginated grid with infinite scroll
- 👤 Detailed profile page with biography, birthdate, birthplace
- ✨ Shimmer loading skeletons
- 🔄 Pull-to-refresh
- 🎨 TMDB-inspired dark theme
