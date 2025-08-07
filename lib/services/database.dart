import 'package:cloud_firestore/cloud_firestore.dart';

class Database {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Add or update user info in Firestore under users/{id}
  Future<void> addUserInfo(Map<String, dynamic> userInfoMap, String id) async {
    try {
      await _firestore
          .collection('users')
          .doc(id)
          .set(userInfoMap, SetOptions(merge: true)); // avoids overwrite
      print("✅ User info added/updated for ID: $id");
    } catch (e) {
      print("❌ Failed to save user info: $e");
      rethrow;
    }
  }

  /// Fetch user info from Firestore using user ID
  Future<Map<String, dynamic>?> getUserInfo(String id) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(id).get();

      if (doc.exists) {
        print("📥 User data fetched for ID: $id");
        return doc.data() as Map<String, dynamic>;
      } else {
        print("⚠️ No user found with ID: $id");
        return null;
      }
    } catch (e) {
      print("❌ Error fetching user info: $e");
      return null;
    }
  }
}
