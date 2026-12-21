import 'package:delivery_app/pages/home_page.dart';
import 'package:delivery_app/services/auth/login_or_register_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  final AsyncSnapshot<User?> session;
  const AuthGate({super.key, required this.session});
  @override
  Widget build(BuildContext context) {
    if (session.hasError)
      return const Scaffold(
        body: Center(child: Text('Unable to load your account.')),
      );
    if (session.connectionState == ConnectionState.waiting)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return session.hasData ? const HomePage() : const LoginOrRegisterState();
  }
}
