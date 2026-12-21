import '../components/auth_layout.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';
import '../services/auth/auth_service.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  // ✅ إصلاح: مراقبة النص عشان نعرف اذا الحقول فاضية
  @override
  void initState() {
    super.initState();
    emailController.addListener(_updateButtonState);
    passwordController.addListener(_updateButtonState);
    confirmPasswordController.addListener(_updateButtonState);
  }

  bool _isButtonEnabled = false;

  void _updateButtonState() {
    final enabled =
        emailController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty &&
        confirmPasswordController.text.trim().isNotEmpty;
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
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    if (!_isButtonEnabled || _isLoading) return;
    if (passwordController.text != confirmPasswordController.text) {
      _showMessage('كلمتا المرور غير متطابقتين.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await _authService.signUpWithEmailAndPassword(
        emailController.text,
        passwordController.text,
      );
    } on FirebaseAuthException catch (error) {
      if (mounted) _showMessage(_messageForAuthError(error.code));
    } catch (_) {
      if (mounted)
        _showMessage('تعذر إنشاء الحساب. تحقق من اتصال الإنترنت وحاول مجددًا.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _messageForAuthError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'صيغة البريد الإلكتروني غير صحيحة.';
      case 'email-already-in-use':
        return 'هذا البريد مسجّل من قبل. سجّلي الدخول بدلًا من ذلك.';
      case 'weak-password':
        return 'كلمة المرور ضعيفة. اختاري كلمة مرور أقوى.';
      case 'operation-not-allowed':
        return 'فعّلي تسجيل الدخول بالبريد وكلمة المرور من Firebase Console.';
      case 'network-request-failed':
        return 'تحققي من اتصال الإنترنت وحاولي مجددًا.';
      default:
        return 'تعذر إنشاء الحساب. تحققي من البيانات وحاولي مجددًا.';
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
        content: Text('يرجى تعبئة جميع الحقول أولًا.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: "Let's create an account for you!",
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

        SizedBox(height: 14),

        MyTextfield(
          controller: confirmPasswordController,
          hintText: 'Confirm Password',
          obscureText: true,
        ),

        SizedBox(height: 25),

        // ✅ إصلاح: الزر يشتغل بس اذا الحقول الثلاثة معبية، والا تظهر رسالة
        MyButton(
          text: _isLoading ? 'Creating account…' : 'Sign Up',
          onTap: _isLoading
              ? null
              : (_isButtonEnabled ? register : _showEmptyFieldsMessage),
        ),

        SizedBox(height: 25),

        Wrap(
          alignment: WrapAlignment.center,
          children: [
            Text(
              'Already have an account?',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            SizedBox(width: 4),
            GestureDetector(
              onTap: widget.onTap,
              child: Text(
                'Login now',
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
