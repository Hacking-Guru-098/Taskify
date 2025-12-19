# Quick Start: Set Up Your Own Firebase Project

## Step 1: Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

## Step 2: Login to Firebase

```bash
firebase login
```

## Step 3: Configure Your Flutter App

```bash
flutterfire configure
```

**Follow the prompts:**
- Select "Create a new Firebase project" or choose existing
- Enter project name
- Select platforms: **Android, iOS, Web, macOS** (all that apply)
- The CLI will automatically update configuration files

## Step 4: Enable Google Sign-In

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Go to **Authentication** → **Sign-in method**
4. Click **Google** → **Enable** → Save

## Step 5: Enable People API

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your Firebase project from the dropdown
3. Go to **APIs & Services** → **Library**
4. Search for **"People API"**
5. Click **Enable**

## Step 6: Configure OAuth Consent Screen

1. In Google Cloud Console → **APIs & Services** → **OAuth consent screen**
2. Choose **External**
3. Fill required fields (App name, support email)
4. Add scopes: `email`, `profile`, `openid`
5. Save

## Step 7: Get Web Client ID and Update Files

1. Firebase Console → **Authentication** → **Sign-in method** → **Google**
2. Copy the **Web client ID** (looks like: `xxxxx.apps.googleusercontent.com`)

### Update these 2 files:

**File 1: `web/index.html`** (line 23-24)
```html
<meta name="google-signin-client_id"
  content="YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com">
```

**File 2: `lib/data/Authentications/google_signin.dart`** (line 16)
```dart
clientId: kIsWeb ? 'YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com' : null,
```

## Step 8: Test

```bash
flutter run -d chrome
```

Try signing in with Google. It should work now! ✅

---

## Troubleshooting

**Error: "People API not enabled"**
→ Complete Step 5 above

**Error: "OAuth consent screen not configured"**
→ Complete Step 6 above

**Error: "Client ID mismatch"**
→ Make sure Step 7 is completed correctly

