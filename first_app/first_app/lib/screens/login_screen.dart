import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import 'home_screen.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';
import '../auth_service.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
@override State<LoginScreen> createState() => _LoginScreenState(); }
class _LoginScreenState
    extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
Future<void> _loginUser() async {
  if (emailController.text.isEmpty || passwordController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('الرجاء إدخال البريد الإلكتروني وكلمة المرور')),
    );
    return; }
await AuthService.setLoggedIn(true);

Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const HomeScreen()),
);
}
@override Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar( title: const Text('تسجيل الدخول'), ), body: Padding( padding: const EdgeInsets.all(16.0), child: Column( children: [ TextField( controller: emailController, decoration: const InputDecoration(labelText: 'البريد الإلكتروني'), ), TextField( controller: passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'كلمة المرور'), ), const SizedBox(height: 20), ElevatedButton( onPressed: _loginUser, child: const Text('تسجيل الدخول'), ), ], ), ), ); } }