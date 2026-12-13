# VODU Flutter (Android)

A native Flutter movie discovery app using TMDB metadata.

## Included
- Arabic dark interface
- Trending, popular, top-rated movies and popular TV
- Search
- Details pages
- Favorites persisted with SharedPreferences
- Poster/backdrop image caching

## Setup
1. Install Flutter and Android Studio.
2. Create a TMDB account and obtain an API Read Access Token.
3. From this folder run:

```bash
flutter pub get
flutter run --dart-define=TMDB_TOKEN=YOUR_TMDB_READ_ACCESS_TOKEN
```

For a release build:

```bash
flutter build apk --release --dart-define=TMDB_TOKEN=YOUR_TMDB_READ_ACCESS_TOKEN
```

Do not commit your API token to source control. For production, proxy API calls through your own backend rather than embedding a long-lived secret in the APK.

## Playback
The app intentionally does not scrape or reuse VODU website streams. The detail page includes a playback integration point. Connect a licensed video provider or your own authorized HLS/DASH stream API, then implement playback with `video_player` and the provider's required DRM/authentication support.

## Attribution
Movie metadata and images are supplied by TMDB. This product uses the TMDB API but is not endorsed or certified by TMDB. Add the attribution required by TMDB's current terms before public release.
