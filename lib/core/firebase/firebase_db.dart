import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lap14/core/firebase/models/user_model.dart';
import 'package:flutter/material.dart';

class FirebaseDataBase {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // function signup
  Future<UserModel?> signUp(String email, String password, String name) async {
    try {
      // Create the account in Firebase Authentication
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Create the user model
      UserModel userModel = UserModel(
        name: name,
        email: email,
        password: password,
        favProducts: [],
      );

      // Save the user data in Firestore
      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());

      // Return the user data
      return userModel;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        debugPrint('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        debugPrint('The account already exists for that email.');
      }

      return null; // In case of an error
    }
  }


  //function login
  Future<UserModel?> login(String email, String password) async {
    try {
      // Sign in with email and password
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Retrieve user data from Firestore
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(credential.user!.uid).get();

      if (userDoc.exists) {
        // Convert the user data to UserModel
        return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
      } else {
        debugPrint('No user data found in Firestore.');
        return null;
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        debugPrint('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        debugPrint('Wrong password provided for that user.');
      }
      return null;
    } catch (e) {
      debugPrint('Login error: $e');
      return null;
    }
  }


}







/*import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lap14/core/firebase/models/user_model.dart';

class FirebaseDataBase{
  final FirebaseAuth  _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  //signup
Future<UserModel> signUp(String email, String password, String name) async {
  UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

  UserModel userModel = UserModel(name: name, email: email, password: password, favProducts: []);
  try{
    _firestore.collection('users').doc(userCredential.user!.uid).set(userModel.toJson());
  }catch(error){
    print(error);
  }
  return userModel;

}
}
*/
