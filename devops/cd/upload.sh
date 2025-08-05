#!/bin/sh
cd flutter_app

echo "Installing Firebase tools..."
curl -sL https://firebase.tools | bash
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-release.apk \
  --app "$FIREBASE_APP_ID" \
  --groups "$FIREBASE_APP_GROUP" \
  --token "$FIREBASE_TOKEN"
