#!/bin/sh
echo "Installing app dependencies..."
cd flutter_app/
flutter clean
flutter pub get

echo "Building APK file..."
flutter build apk --release
