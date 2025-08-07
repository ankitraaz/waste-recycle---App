import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:waste_recycle/pages/login_page.dart';
import 'package:waste_recycle/services/database.dart';

Future<Map<String, dynamic>?> signInWithGoogle() async {
  try {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    if (googleUser == null) {
      print("❌ Sign-in cancelled by user");
      return null;
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential = await FirebaseAuth.instance
        .signInWithCredential(credential);

    final User? user = userCredential.user;

    if (user != null) {
      final Map<String, dynamic> userInfoMap = {
        'email': user.email,
        'name': user.displayName,
        'image': user.photoURL,
        'id': user.uid,
        'timestamp': DateTime.now(),
      };

      await Database().addUserInfo(userInfoMap, user.uid);
      print("✅ User signed in and saved: ${user.email}");

      return userInfoMap;
    }

    print("❌ User object was null after sign-in");
    return null;
  } catch (e) {
    print("❌ Google Sign-In Error: $e");
    return null;
  }
}

/// ✅ Sign-out and navigate to LoginPage (without touching other files)
Future<void> signOutFromGoogle(BuildContext context) async {
  try {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  } catch (e) {
    print("❌ Sign-Out Error: $e");
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error signing out: $e')));
    }
  }
}
