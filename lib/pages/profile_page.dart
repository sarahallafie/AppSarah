import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'login_page.dart';

class ProfilePage extends StatelessWidget {
  final UserModel? currentUser;
  const ProfilePage({super.key, this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), elevation: 0, backgroundColor: Colors.transparent),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Center(child: CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50))),
          const SizedBox(height: 12),
          Text(currentUser?.username ?? 'Guest User', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          if (currentUser == null) const Text('Not signed in', style: TextStyle(color: Colors.grey)),
          const Spacer(),
          ListTile(
            leading: Icon(currentUser == null ? Icons.login : Icons.logout, color: currentUser == null ? const Color(0xFFF5B612) : Colors.red),
            title: Text(currentUser == null ? 'Sign In' : 'Logout', style: TextStyle(color: currentUser == null ? const Color(0xFFF5B612) : Colors.red, fontWeight: FontWeight.bold)),
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage())),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}