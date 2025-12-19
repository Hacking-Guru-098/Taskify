# Next Steps to Complete Firebase Setup

## ✅ Completed:
- [x] Firebase project created: `taskify-5bf7b`
- [x] Android app registered
- [x] `google-services.json` placed correctly
- [x] Android config updated in `firebase_options.dart`

## 📋 What You Need to Do Next:

### Step 1: Add Web App to Firebase

1. Go to your Firebase Console: https://console.firebase.google.com/
2. Select your project: **taskify-5bf7b**
3. Click the **Web icon** (`</>`) to add a web app
4. Register app:
   - App nickname: "TaskManager Web"
   - **Don't check** "Also set up Firebase Hosting" (unless you want it)
5. **Copy the Firebase config** - you'll see something like:
   ```javascript
   const firebaseConfig = {
     apiKey: "AIza...",
     authDomain: "taskify-5bf7b.firebaseapp.com",
     projectId: "taskify-5bf7b",
     storageBucket: "taskify-5bf7b.firebasestorage.app",
     messagingSenderId: "276325109828",
     appId: "1:276325109828:web:xxxxx"
   };
   ```

### Step 2: Update Web Config in `lib/firebase_options.dart`

After you get the web config, I'll help you update it. The values you need:
- `apiKey`: From the config
- `appId`: From the config (format: `1:276325109828:web:xxxxx`)
- `messagingSenderId`: `276325109828` (your project number)
- `projectId`: `taskify-5bf7b`
- `authDomain`: `taskify-5bf7b.firebaseapp.com`
- `storageBucket`: `taskify-5bf7b.firebasestorage.app`
- `measurementId`: Optional (can be empty string `''`)

### Step 3: Enable Google Sign-In

1. In Firebase Console → **Authentication** → **Sign-in method**
2. Click **Google** → Toggle **Enable**
3. Enter your support email
4. Click **Save**
5. **IMPORTANT**: Copy the **Web client ID** (looks like: `xxxxx.apps.googleusercontent.com`)

### Step 4: Update Web Client ID in Code

After you get the Web Client ID, I'll update:
- `web/index.html` (line 23-24)
- `lib/data/Authentications/google_signin.dart` (line 16)

### Step 5: Enable People API

1. Go to: https://console.cloud.google.com/
2. **Select your Firebase project** `taskify-5bf7b` from the project dropdown (top bar)
3. Go to **APIs & Services** → **Library**
4. Search for **"People API"**
5. Click on it → Click **Enable**
6. Wait a minute for it to activate

### Step 6: Configure OAuth Consent Screen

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

### Step 7: Test It!

```bash
flutter run -d chrome
```

Try signing in with Google - it should work! ✅

---

## Quick Checklist

- [ ] Web app added to Firebase (config copied)
- [ ] Web config updated in `firebase_options.dart`
- [ ] Google Sign-In enabled (Web client ID copied)
- [ ] `web/index.html` updated with Web client ID
- [ ] `lib/data/Authentications/google_signin.dart` updated with Web client ID
- [ ] People API enabled in Google Cloud Console
- [ ] OAuth consent screen configured
- [ ] Tested Google Sign-In

---

**Let me know when you've completed Step 1 (Add Web App) and I'll help you update the web config!**

