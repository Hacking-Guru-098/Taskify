# Quick Reference: Files to Update After Firebase Setup

After running `flutterfire configure`, you'll need to manually update these files:

## 1. web/index.html

Update line 23-24 with your **Web Client ID** from Firebase Console:
- Go to: Firebase Console → Authentication → Sign-in method → Google
- Copy the **Web client ID** (format: `xxxxx.apps.googleusercontent.com`)

```html
<meta name="google-signin-client_id"
  content="YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com">
```

## 2. lib/data/Authentications/google_signin.dart

Update line with your **Web Client ID** (same as above):

```dart
clientId: kIsWeb ? 'YOUR_WEB_CLIENT_ID_HERE.apps.googleusercontent.com' : null,
```

## Files Auto-Updated by `flutterfire configure`:

✅ `lib/firebase_options.dart` - Auto-updated
✅ `android/app/google-services.json` - Auto-downloaded
✅ `ios/Runner/GoogleService-Info.plist` - Auto-downloaded  
✅ `macos/Runner/GoogleService-Info.plist` - Auto-downloaded

## Verification Checklist

- [ ] Firebase project created
- [ ] `flutterfire configure` completed successfully
- [ ] Google Sign-In enabled in Firebase Console
- [ ] People API enabled in Google Cloud Console
- [ ] OAuth consent screen configured
- [ ] `web/index.html` updated with Web Client ID
- [ ] `lib/data/Authentications/google_signin.dart` updated with Web Client ID
- [ ] Tested Google Sign-In on web

