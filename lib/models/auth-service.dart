import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../models/user-model.dart';
import '../providers/user-provider.dart';
import '../screens/login-page/login-page.dart';

class Authentication {
  FirebaseAuth auth = FirebaseAuth.instance;

  // login
  Future<void> login(
      Users users, AuthNotifier authNotifier, BuildContext context) async {
    final snackBar = SnackBar(
      content: Text(
        "Checking Credentials, Please wait...",
        style: TextStyle(fontSize: 36, color: Colors.black),
      ),
      backgroundColor: Colors.pinkAccent,
      duration: Duration(seconds: 6),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    try {
      UserCredential? result;
      result = await auth.signInWithEmailAndPassword(
          email: users.email.toString().trim(),
          password: users.password.toString().trim());

      if (result != null) {
        User? user = auth.currentUser;
        // check email verification
        if (user!.emailVerified) {
          print('Logged In: $user');
          authNotifier.setUser(user);
          await getUserDetails(authNotifier, context);

          if (user.email == "a.attaher@outlook.com") {}
        } else {
          auth.signOut();
        }
      }
    } on FirebaseAuthException catch (e) {
      //toast(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: crimsonColor,
          content: Text(
            "Error Occured: ${e.message}",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
      /*showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text("${e.message}"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        ),
      );*/
    }
  }

  // to upload user data
  Future<void> uploadUserData(Users users, bool userDataUploaded) async {
    bool userDataUploadVar = userDataUploaded;

    User? currentUser = auth.currentUser;
    users.uuid = currentUser!.uid;

    CollectionReference userRef =
        FirebaseFirestore.instance.collection('users');

    // check data uploaded or not
    if (userDataUploadVar != true) {
      await userRef
          .doc(currentUser.uid)
          .set(users.toMap())
          .catchError((e) => print(e))
          .then((value) => userDataUploadVar = true);
    }
  }

  // to get user details
  Future<void> getUserDetails(AuthNotifier authNotifier, context) async {
    FirebaseFirestore.instance
        .collection('users')
        .doc(authNotifier.user?.uid)
        .get()
        .then((value) {
      if (value.exists) {
        Navigator.pushNamedAndRemoveUntil(
            context, "/admin-home", (route) => false);
      } else {
        final snackBar = SnackBar(
          content: Text(
            "No record found, your not an admin",
            style: TextStyle(fontSize: 36, color: Colors.black),
          ),
          backgroundColor: Colors.pinkAccent,
          duration: Duration(seconds: 6),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }).catchError((e) => print(e));
  }

  // initialize current user
  Future<void> initializeCurrentUser(AuthNotifier authNotifier, context) async {
    User? user = auth.currentUser;

    if (user != null) {
      authNotifier.setUser(user);
      await getUserDetails(authNotifier, context);
    }
  }

  // signout
  Future<void> signOut(BuildContext context) async {
    await auth.signOut();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => LoginPage(),
      ),
    );
  }
}
