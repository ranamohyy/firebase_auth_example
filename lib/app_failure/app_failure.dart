import 'package:firebase_auth/firebase_auth.dart';

class AppFailure {
  String catchingFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
        return 'wrong password';
      case 'invalid-email':
        return 'Invalid Email ';
      case 'wrong-password':
        return 'wrong password';
      case 'email-already-in-use':
        return 'Email Already Exist';
      case 'user-not-found':
        return 'No Email Found';
      case 'weak-password':
        return "The password provided is too weak";
      default:
        return 'un expected error';
    }
  }
}
