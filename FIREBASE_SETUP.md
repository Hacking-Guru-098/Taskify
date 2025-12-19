# Firebase Setup Guide

Since you cloned this project, you need to set up your own Firebase project. Follow these steps:

## Step 1: Install FlutterFire CLI (if not already installed)

```bash
dart pub global activate flutterfire_cli
```

## Step 2: Login to Firebase

```bash
firebase login
```

## Step 3: Create a New Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or "Create a project"
3. Enter a project name (e.g., "taskmanager")
4. Follow the setup wizard
5. **Important**: Enable Google Analytics if you want it (optional)

## Step 4: Configure Flutter App with FlutterFire CLI

Run this command in your project root directory:

```bash
flutterfire configure
```

This will:
- Detect your Flutter apps (Android, iOS, Web, macOS)
- Let you select which platforms to configure
- Automatically update `lib/firebase_options.dart`
- Download and place configuration files in the correct locations

**Follow the prompts:**
- Select your Firebase project
- Select platforms: Android, iOS, Web, macOS (select all you need)
- For Android: Use the default package name or update if needed
- For iOS: Use the default bundle ID or update if needed

## Step 5: Enable Google Sign-In in Firebase

1. In Firebase Console, go to **Authentication** → **Sign-in method**
2. Click on **Google** provider
3. Click **Enable**
4. Enter your project support email
5. Click **Save**

## Step 6: Enable People API (for Google Sign-In on Web)

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your Firebase project (it should appear in the project dropdown)
3. Go to **APIs & Services** → **Library**
4. Search for "People API"
5. Click on it and click **Enable**

## Step 7: Configure OAuth Consent Screen (if needed)

1. In Google Cloud Console, go to **APIs & Services** → **OAuth consent screen**
2. Choose **External** (unless you have a Google Workspace)
3. Fill in the required information:
   - App name
   - User support email
   - Developer contact email
4. Add scopes: `email`, `profile`, `openid`
5. Add test users if your app is in testing mode
6. Save and continue

## Step 8: Get Web Client ID for Google Sign-In

1. In Firebase Console, go to **Authentication** → **Sign-in method** → **Google**
2. Copy the **Web client ID** (it looks like: `xxxxx.apps.googleusercontent.com`)
3. Update `web/index.html` with this client ID (see instructions below)

## Step 9: Update web/index.html

After running `flutterfire configure`, you'll need to manually update the Google Sign-In client ID in `web/index.html`:

Replace the `google-signin-client_id` meta tag with your Web client ID from Step 8.

## Step 10: Test the Setup

1. Run your app: `flutter run -d chrome` (for web)
2. Try signing in with Google
3. Check Firebase Console → Authentication → Users to see if the user was created

## Troubleshooting

- **People API Error**: Make sure you enabled People API in Step 6
- **OAuth Error**: Make sure OAuth consent screen is configured (Step 7)
- **Client ID Mismatch**: Make sure the client ID in `web/index.html` matches the Web client ID from Firebase

## Alternative: Manual Configuration

If you prefer to configure manually or the CLI doesn't work:

1. Create Firebase project in console
2. Add Android app: Get `google-services.json` → place in `android/app/`
3. Add iOS app: Get `GoogleService-Info.plist` → place in `ios/Runner/` and `macos/Runner/`
4. Add Web app: Copy config → update `lib/firebase_options.dart`
5. Enable Google Sign-In in Authentication
6. Enable People API in Google Cloud Console

