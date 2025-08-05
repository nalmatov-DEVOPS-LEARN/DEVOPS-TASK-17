#!/bin/sh
echo "Installing app dependencies..."
flutter clean
flutter pub get

echo "Building APK file..."
flutter build apk --release
