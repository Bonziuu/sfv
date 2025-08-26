@echo off
REM Dodaje zależności do pubspec.yaml (wykryje odpowiednie wersje)
flutter pub add go_router
flutter pub add flutter_riverpod
flutter pub add ffmpeg_kit_flutter_full
flutter pub add video_player
flutter pub add file_picker
flutter pub add purchases_flutter
flutter pub add google_mobile_ads
flutter pub add firebase_core
flutter pub add firebase_analytics
flutter pub add firebase_crashlytics
flutter pub add firebase_remote_config
flutter pub add firebase_auth
flutter pub add cloud_functions
flutter pub add firebase_storage
flutter pub add intl
echo.
echo [OK] Zależności dodane. Uruchom: flutter pub get
