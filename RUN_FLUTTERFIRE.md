# Running FlutterFire Configure

Since FlutterFire CLI needs to be run with `dart pub global run`, use this command:

## Command to Run:

```bash
dart pub global run flutterfire_cli:flutterfire configure
```

## What Will Happen:

1. **Login**: It will open your browser to login to Firebase/Google
2. **Select/Create Project**: Choose an existing project or create a new one
3. **Select Platforms**: Choose which platforms to configure:
   - ✅ Android
   - ✅ iOS (if you have Mac)
   - ✅ Web
   - ✅ macOS (if you have Mac)
   - ✅ Windows (optional)
   - ✅ Linux (optional)

4. **Auto-Configuration**: The CLI will automatically:
   - Update `lib/firebase_options.dart`
   - Download `android/app/google-services.json`
   - Download `ios/Runner/GoogleService-Info.plist` (if iOS selected)
   - Download `macos/Runner/GoogleService-Info.plist` (if macOS selected)

## After Running the Command:

You'll still need to manually update 2 files with your **Web Client ID**:

1. **Get Web Client ID**:
   - Go to Firebase Console → Authentication → Sign-in method → Google
   - Copy the **Web client ID**

2. **Update `web/index.html`** (line 23-24):
   ```html
   <meta name="google-signin-client_id"
     content="YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com">
   ```

3. **Update `lib/data/Authentications/google_signin.dart`** (line 16):
   ```dart
   clientId: kIsWeb ? 'YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com' : null,
   ```

## Then Enable:

- ✅ Google Sign-In in Firebase Console (Authentication → Sign-in method)
- ✅ People API in Google Cloud Console (APIs & Services → Library)
- ✅ OAuth Consent Screen (APIs & Services → OAuth consent screen)

