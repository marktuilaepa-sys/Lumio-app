#!/bin/bash

# Exit on error
set -e

# Step 1: Install Capacitor CLI
npm install --save @capacitor/core @capacitor/cli

# Step 2: Initialize Capacitor project
npx cap init chatbot-app com.example.chatbotapp --web-dir=build

# Step 3: Add Android platform
npx cap add android

# Step 4: Build React project
npm run build

# Step 5: Copy build to native platforms
npx cap copy

# Step 6: Open Android project in Android Studio
npx cap open android

echo "Capacitor setup complete. You can now build and run the Android app in Android Studio."
