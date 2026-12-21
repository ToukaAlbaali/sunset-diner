import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  // get instance of firebase auth
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // get current user
  User? getCurrentUser(){
    return _auth.currentUser;
  }

  // sign in
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async{
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // sign up
  Future<UserCredential> signUpWithEmailAndPassword(String email, String password) async{
    return _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
