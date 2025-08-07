import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:waste_recycle/pages/admin_approval_page.dart';
import 'package:waste_recycle/pages/approved_items.dart';
import 'package:waste_recycle/pages/profile.dart'; // import admin page

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String? currentUserRole;

  @override
  void initState() {
    super.initState();
    fetchUserRole();
  }

  Future<void> fetchUserRole() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      if (doc.exists && doc.data()!.containsKey('role')) {
        setState(() {
          currentUserRole = doc['role'];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.green,
      ),
      body: currentUserRole == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                ListTile(
                  title: const Text('Profile'),
                  leading: const Icon(Icons.person),
                  onTap: () {
                    // navigate to profile
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProfilePage(userId: 'put-current-user-id-here'),
                      ),
                    );
                  },
                ),

                // ✅ Only show for admin
                if (currentUserRole == 'admin')
                  ListTile(
                    title: const Text('Approval Panel'),
                    leading: const Icon(Icons.verified_user),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminApprovalPage(),
                        ),
                      );
                    },
                  ),

                if (currentUserRole == 'admin')
                  ListTile(
                    title: const Text('Approved Items'),
                    leading: const Icon(Icons.check_circle_outline),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ApprovedItemsPage(),
                        ),
                      );
                    },
                  ),

                ListTile(
                  title: const Text('Logout'),
                  leading: const Icon(Icons.logout),
                  onTap: () {
                    FirebaseAuth.instance.signOut();
                  },
                ),
              ],
            ),
    );
  }
}
