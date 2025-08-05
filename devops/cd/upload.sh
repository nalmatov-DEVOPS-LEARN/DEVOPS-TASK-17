#!/bin/sh
echo "Installing Firebase tools..."
curl -sL https://firebase.tools | bash

echo "Upload to Firebase..."
firebase appdistribution:distribute flutter_app/build/app/outputs/flutter-apk/app-release.apk \
  --app "$FIREBASE_APP_ID" \
  --groups "$FIREBASE_APP_GROUP" \
  --token "$FIREBASE_TOKEN"
