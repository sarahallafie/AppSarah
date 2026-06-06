import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/user_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();

  void _register() async {
    if (_userController.text.isNotEmpty && _passController.text.isNotEmpty) {
      await DatabaseHelper.instance.register(UserModel(username: _userController.text, password: _passController.text, role: 'user'));
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful! Please login.')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Create Account', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            CustomTextField(label: 'Username', hint: 'Enter username', controller: _userController),
            const SizedBox(height: 16),
            CustomTextField(label: 'Password', hint: 'Enter password', controller: _passController, isPassword: true),
            const SizedBox(height: 32),
            CustomButton(text: 'Sign Up', onPressed: _register),
          ],
        ),
      ),
    );
  }
}