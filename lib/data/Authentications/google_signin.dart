import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:taskmanager/data/databse/database_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class Auth {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  
  // Configure GoogleSignIn with scopes that don't require People API
  static GoogleSignIn get _googleSignIn {
    return GoogleSignIn(
      // Only request email and profile scopes - these don't require People API
      scopes: ['email', 'profile'],
      // Client ID from web/index.html - helps with web configuration
      clientId: kIsWeb ? '276325109828-q66kvmpn3bsa7n8blfsdp0hiropice3n.apps.googleusercontent.com' : null,
      // For web, this prevents the People API from being called
    );
  }
  
  static Future<UserCredential?> googleSignin() async {
    try {
      print("Starting Google Sign-In...");
      
      // Try silent sign-in first (for web compatibility)
      GoogleSignInAccount? googleUser;
      if (kIsWeb) {
        googleUser = await _googleSignIn.signInSilently();
        if (googleUser == null) {
          googleUser = await _googleSignIn.signIn();
        }
      } else {
        googleUser = await _googleSignIn.signIn();
      }
      
      if (googleUser == null) {
        print("Google Sign-In canceled by user.");
        return null;
      }

      print("Getting Google Authentication...");
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print("Signing in with Firebase...");
      UserCredential userCredential = await auth.signInWithCredential(credential);
      
      if (userCredential.user != null) {
        print("Firebase sign-in successful: ${userCredential.user!.email}");
        // Save user data to Firestore (non-blocking, don't wait for it)
        try {
          Database.firestore
              .collection('User')
              .doc(userCredential.user!.email.toString())
              .set(
            {
              'email': userCredential.user!.email.toString(),
              'photoUrl': userCredential.user!.photoURL,
              'userName': userCredential.user!.displayName
            },
            SetOptions(merge: true),
          ).catchError((error) {
            print("Error saving user to Firestore: $error");
            // Don't fail the sign-in if Firestore write fails
          });
        } catch (e) {
          print("Error saving user to Firestore: $e");
          // Don't fail the sign-in if Firestore write fails
        }
      }
      
      return userCredential;
    } catch (e) {
      print("Error during Google Sign-In: $e");
      
      // Check if it's a People API error
      if (e.toString().contains('People API') || e.toString().contains('people.googleapis.com')) {
        print("\n⚠️ People API Error Detected!");
        print("The Google Sign-In requires the People API to be enabled in your Google Cloud project.");
        print("To fix this:");
        print("1. Go to Google Cloud Console → APIs & Services → Library");
        print("2. Search for 'People API' and enable it");
        print("3. Wait a few minutes for the changes to propagate");
        print("4. Try signing in again");
        print("\nNote: If you're using a cloned project, you may need to set up your own Firebase project.");
        print("See FIREBASE_SETUP.md for instructions.\n");
      }
      
      return null;
    }
  }

  static Future<void> GoogleLogout() async {
    await _googleSignIn.signOut();
    await auth.signOut();
  }
}
