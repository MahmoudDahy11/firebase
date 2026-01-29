import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/error/custom_excption.dart';

/*
 * FirebaseService class
 * handles user authentication with Firebase
 * supports email/password, Google, and Facebook sign-in methods
 * rest the password 
 * manages user data in Firestore
 * saves user session data locally using LocalStorageService
 * throws CustomException on errors with appropriate messages
 */
class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  FirebaseFirestore get firestoreInstance => firestore;

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw CustomException(errMessage: 'User creation failed.');
      }

      await user.updateDisplayName(name);
      await user.reload();
      log("✅ User created: ${user.email}");
      return user;
    } on FirebaseAuthException catch (e) {
      throw CustomException(errMessage: e.message ?? 'Firebase Auth error');
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) throw CustomException(errMessage: 'Sign in failed');

      return user;
    } on FirebaseAuthException catch (e) {
      throw CustomException(errMessage: e.message ?? 'Firebase Auth error');
    }
  }

  Future<User> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw CustomException(errMessage: "Google sign-in cancelled.");
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw CustomException(errMessage: "No user returned from Firebase.");
      }

      return user;
    } catch (e) {
      throw CustomException(errMessage: e.toString());
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw CustomException(errMessage: e.toString());
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw CustomException(
        errMessage: e.message ?? 'Failed to send reset email',
      );
    } catch (e) {
      throw CustomException(errMessage: e.toString());
    }
  }
}
