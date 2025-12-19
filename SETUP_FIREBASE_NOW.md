# Firebase Setup - Manual Method (No CLI Required)

Since npm/Firebase CLI installation is having issues, let's set up Firebase manually. This is actually straightforward!

## Step 1: Create Firebase Project

1. Go to: https://console.firebase.google.com/
2. Click **"Add project"** or **"Create a project"**
3. Project name: `taskify` (or any name you prefer)
4. Follow the wizard (you can skip Google Analytics if you want)
5. **Remember your Project ID** (shown after creation)

## Step 2: Add Web App to Firebase

1. In Firebase Console, click the **Web icon** (`</>`)
2. Register app:
   - App nickname: "TaskManager Web"
   - **Don't check** "Also set up Firebase Hosting" (unless you want it)
3. **Copy the config** - you'll see:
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

## Step 3: Update `lib/firebase_options.dart`

Open `lib/firebase_options.dart` and replace the `web` section (around line 46-54) with your values:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'PASTE_YOUR_API_KEY_HERE',
  appId: 'PASTE_YOUR_APP_ID_HERE',
  messagingSenderId: 'PASTE_YOUR_MESSAGING_SENDER_ID_HERE',
  projectId: 'PASTE_YOUR_PROJECT_ID_HERE',
  authDomain: 'PASTE_YOUR_PROJECT_ID_HERE.firebaseapp.com',
  storageBucket: 'PASTE_YOUR_PROJECT_ID_HERE.appspot.com',
  measurementId: 'PASTE_YOUR_MEASUREMENT_ID_HERE', // Optional, can be empty string
);
```

## Step 4: Add Android App

1. Click **Android icon** in Firebase Console
2. Register app:
   - **Package name**: `com.example.taskmanager` (found in your build.gradle)
   - App nickname: "TaskManager Android"
3. Download `google-services.json`
4. **Replace** `android/app/google-services.json` with the downloaded file

## Step 5: Enable Google Sign-In

1. Firebase Console → **Authentication** → **Sign-in method**
2. Click **Google** → Toggle **Enable**
3. Enter your support email
4. Click **Save**
5. **IMPORTANT**: Copy the **Web client ID** (looks like: `xxxxx.apps.googleusercontent.com`)

## Step 6: Update Web Client ID in Code

**File 1: `web/index.html`** - Update line 23-24:
```html
<meta name="google-signin-client_id"
  content="PASTE_YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com">
```

**File 2: `lib/data/Authentications/google_signin.dart`** - Update line 16:
```dart
clientId: kIsWeb ? 'PASTE_YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com' : null,
```

## Step 7: Enable People API

1. Go to: https://console.cloud.google.com/
2. **Select your Firebase project** from the project dropdown (top bar)
3. Go to **APIs & Services** → **Library**
4. Search for **"People API"**
5. Click on it → Click **Enable**
6. Wait a minute for it to activate

## Step 8: Configure OAuth Consent Screen

1. In Google Cloud Console → **APIs & Services** → **OAuth consent screen**
2. Choose **External** (unless you have Google Workspace)
3. Fill in:
   - **App name**: TaskManager (or your app name)
   - **User support email**: Your email
   - **Developer contact email**: Your email
4. Click **Save and Continue**
5. On Scopes page, click **Add or Remove Scopes**
6. Add these scopes:
   - `.../auth/userinfo.email`
   - `.../auth/userinfo.profile`
   - `openid`
7. Click **Update** → **Save and Continue**
8. On Test users (if in testing mode), add your email → **Save and Continue**
9. Review and **Back to Dashboard**

## Step 9: Test It!

```bash
flutter run -d chrome
```

Try signing in with Google - it should work! ✅

---

## Quick Checklist

- [ ] Firebase project created
- [ ] Web app added (config copied)
- [ ] `lib/firebase_options.dart` updated
- [ ] Android app added (`google-services.json` downloaded)
- [ ] Google Sign-In enabled (Web client ID copied)
- [ ] `web/index.html` updated with Web client ID
- [ ] `lib/data/Authentications/google_signin.dart` updated with Web client ID
- [ ] People API enabled in Google Cloud Console
- [ ] OAuth consent screen configured
- [ ] Tested Google Sign-In

