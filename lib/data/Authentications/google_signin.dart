import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:taskmanager/data/databse/database_functions.dart';

class Auth {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static Future<UserCredential?> googleSignin() async {
    try {
      print("Starting Google Sign-In...");
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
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
        await Database.firestore
            .collection('User')
            .doc(userCredential.user!.email.toString())
            .set(
          {
            'email': userCredential.user!.email.toString(),
            'photoUrl': userCredential.user!.photoURL,
            'userName': userCredential.user!.displayName
          },
          SetOptions(merge: true),
        );
      }
      
      return userCredential;
    } catch (e) {
      print("Error during Google Sign-In: $e");
      return null;
    }
  }

  static Future<void> GoogleLogout() async {
    await auth.signOut();
  }
}
