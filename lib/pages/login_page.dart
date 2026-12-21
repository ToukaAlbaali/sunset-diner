import '../components/auth_layout.dart';
import 'package:delivery_app/components/my_button.dart';
import 'package:delivery_app/services/auth/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../components/my_textfield.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key, this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  // ✅ إصلاح: مراقبة النص عشان نعرف اذا الحقول فاضية
  @override
  void initState() {
    super.initState();
    emailController.addListener(_updateButtonState);
    passwordController.addListener(_updateButtonState);
  }

  bool _isButtonEnabled = false;

  void _updateButtonState() {
    final enabled =
        emailController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
    if (_isButtonEnabled != enabled) {
      setState(() {
        _isButtonEnabled = enabled;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!_isButtonEnabled || _isLoading) return;
    setState(() => _isLoading = true);
    try {
      await _authService.signInWithEmailAndPassword(
        emailController.text,
        passwordController.text,
      );
    } on FirebaseAuthException catch (error) {
      if (mounted) _showMessage(_messageForAuthError(error.code));
    } catch (_) {
      if (mounted)
        _showMessage('تعذر تسجيل الدخول. تحقق من اتصال الإنترنت وحاول مجددًا.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _messageForAuthError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'صيغة البريد الإلكتروني غير صحيحة.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
      case 'user-disabled':
        return 'هذا الحساب معطّل. تواصلي مع الدعم.';
      case 'too-many-requests':
        return 'محاولات كثيرة. انتظري قليلًا ثم حاولي مجددًا.';
      case 'network-request-failed':
        return 'تحققي من اتصال الإنترنت وحاولي مجددًا.';
      case 'operation-not-allowed':
        return 'فعّلي تسجيل الدخول بالبريد وكلمة المرور من Firebase Console.';
      default:
        return 'تعذر تسجيل الدخول. تحققي من البيانات وحاولي مجددًا.';
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // ✅ إصلاح: رسالة تنبيه اذا الحقول فاضية
  void _showEmptyFieldsMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('يرجى تعبئة البريد الإلكتروني وكلمة المرور أولًا.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: "Food Delivery App",
      children: [
        MyTextfield(
          controller: emailController,
          hintText: 'Email',
          obscureText: false,
        ),

        SizedBox(height: 14),

        MyTextfield(
          controller: passwordController,
          hintText: 'Password',
          obscureText: true,
        ),

        SizedBox(height: 25),

        // ✅ إصلاح: الزر يشتغل بس اذا الحقول معبية، والا تظهر رسالة
        MyButton(
          text: _isLoading ? 'Signing in…' : 'Sign In',
          onTap: _isLoading
              ? null
              : (_isButtonEnabled ? login : _showEmptyFieldsMessage),
        ),

        SizedBox(height: 25),

        Wrap(
          alignment: WrapAlignment.center,
          children: [
            Text(
              'Not a member?',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            SizedBox(width: 4),
            GestureDetector(
              onTap: widget.onTap,
              child: Text(
                'Register now',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
