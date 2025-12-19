# Manual Firebase Setup (Alternative Method)

Since the interactive CLI might not work in this environment, here's how to set up Firebase manually:

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"** or **"Create a project"**
3. Enter project name (e.g., "taskmanager")
4. Follow the setup wizard
5. **Note your Project ID** (you'll need it)

## Step 2: Add Web App

1. In Firebase Console, click the **Web icon** (`</>`)
2. Register your app:
   - App nickname: "TaskManager Web"
   - Check "Also set up Firebase Hosting" (optional)
3. **Copy the Firebase configuration** - you'll see something like:
   ```javascript
   const firebaseConfig = {
     apiKey: "AIza...",
     authDomain: "your-project.firebaseapp.com",
     projectId: "your-project-id",
     storageBucket: "your-project.appspot.com",
     messagingSenderId: "123456789",
     appId: "1:123456789:web:abc123"
   };
   ```

## Step 3: Add Android App

1. Click **Android icon** in Firebase Console
2. Register app:
   - Package name: Check `android/app/build.gradle` for `applicationId` (usually `com.example.taskmanager`)
   - App nickname: "TaskManager Android"
3. Download `google-services.json`
4. Place it in `android/app/google-services.json` (replace existing)

## Step 4: Add iOS App (if needed)

1. Click **iOS icon** in Firebase Console
2. Register app:
   - Bundle ID: Check `ios/Runner/Info.plist` for `CFBundleIdentifier` (usually `com.example.taskmanager`)
   - App nickname: "TaskManager iOS"
3. Download `GoogleService-Info.plist`
4. Place it in `ios/Runner/GoogleService-Info.plist` (replace existing)

## Step 5: Update `lib/firebase_options.dart`

Replace the `web` configuration with your values from Step 2:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: 'YOUR_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
  storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  measurementId: 'YOUR_MEASUREMENT_ID', // Optional
);
```

## Step 6: Enable Google Sign-In

1. Firebase Console → **Authentication** → **Sign-in method**
2. Click **Google** → **Enable**
3. Enter support email
4. **Copy the Web client ID** (looks like: `xxxxx.apps.googleusercontent.com`)

## Step 7: Update Web Client ID

**File 1: `web/index.html`** (line 23-24)
```html
<meta name="google-signin-client_id"
  content="YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com">
```

**File 2: `lib/data/Authentications/google_signin.dart`** (line 16)
```dart
clientId: kIsWeb ? 'YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com' : null,
```

## Step 8: Enable People API

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your Firebase project from dropdown
3. **APIs & Services** → **Library**
4. Search **"People API"**
5. Click **Enable**

## Step 9: Configure OAuth Consent Screen

1. Google Cloud Console → **APIs & Services** → **OAuth consent screen**
2. Choose **External**
3. Fill required fields:
   - App name
   - User support email
   - Developer contact email
4. Add scopes: `email`, `profile`, `openid`
5. Save

## Step 10: Test

```bash
flutter run -d chrome
```

Try Google Sign-In - it should work! ✅

