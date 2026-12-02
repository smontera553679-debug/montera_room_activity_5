import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatefulWidget {
  final User user;

  const ProfilePage({
    super.key,
    required this.user,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool signingOut = false;

  Future<void> logout() async {
    setState(() {
      signingOut = true;
    });

    try {
      await FirebaseAuth.instance.signOut();
      // AuthGate automatically displays Login.
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to sign out. Please retry.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          signingOut = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.pink,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'SHARLAGNE ERICKA MONTERA',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Logged in as: ${widget.user.email ?? ''}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.badge),
                  title: Text('Student ID'),
                  subtitle: Text('553679'),
                ),
                const ListTile(
                  leading: Icon(Icons.school),
                  title: Text('Course and Section'),
                  subtitle: Text('BSIT — CCE 106'),
                ),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text('Account Email'),
                  subtitle: Text(widget.user.email ?? ''),
                ),
                ListTile(
                  leading: const Icon(Icons.key),
                  title: const Text('Firebase UID'),
                  subtitle: SelectableText(widget.user.uid),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: signingOut ? null : logout,
            icon: const Icon(Icons.logout),
            label: Text(signingOut ? 'Signing out...' : 'Logout'),
          ),
        ],
      ),
    );
  }
}