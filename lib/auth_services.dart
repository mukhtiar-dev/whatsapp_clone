import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

final auth = FirebaseAuth.instance;

class AuthServices {
  Future<String> registration(
      {required String email, required String password}) async {
    try {
      await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return "success";
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return "This email is already registered.";
      } else if (e.code == 'invalid-email') {
        return "The email address is invalid.";
      } else if (e.code == 'weak-password') {
        return "Password is too weak (min 6 characters).";
      } else {
        return "Auth error: ${e.message}";
      }
    } catch (e) {
      return "Something went wrong: $e";
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Fluttertoast.showToast(msg: "Login successful!");
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
