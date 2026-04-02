import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:messageme_app/core/errors/exception.dart';

class AuthApiServices {
  Future<bool> signIn({required String email, required String password}) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential' ||
          e.code == 'user-not-found' ||
          e.code == 'wrong-password') {
        throw InvalidCredentialsException();
      } else if (e.code == 'network-request-failed') {
        throw NetworkException();
      } else if (e.code == 'too-many-request') {
        throw TooManyRequestsException();
      } else {
        throw GenericAuthException();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<bool> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
      if (credential.user != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(credential.user!.uid)
            .set({
              'uid': credential.user!.uid,
              'name': name,
              'email': email,
              'createdAt': FieldValue.serverTimestamp(),
            });
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw WeakPasswordException();
      } else if (e.code == 'email-already-in-use') {
        throw EmailAlreadyInUseException();
      } else if (e.code == 'network-request-failed') {
        throw NetworkException();
      } else if (e.code == 'too-many-request') {
        throw TooManyRequestsException();
      } else {
        throw GenericAuthException();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // إرسال رابط التحقق للبريد الإلكتروني
  Future<void> sendEmailVerification() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    }
  }

  // التأكد من تفعيل البريد (مع عمل reload لتحديث الحالة)
  Future<bool> isEmailVerified() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await user.reload(); // ضروري لتحديث حالة emailVerified من السيرفر
      return FirebaseAuth.instance.currentUser!.emailVerified;
    }
    return false;
  }

  Future<bool> getUserInfo() async {
    return FirebaseAuth.instance.currentUser?.uid != null;
  }

  Future<bool> signOut() async {
    await FirebaseAuth.instance.signOut();
    return true;
  }
}