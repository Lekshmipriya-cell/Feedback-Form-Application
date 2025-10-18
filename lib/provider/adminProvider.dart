import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';


class AdminProvider extends ChangeNotifier {
  User? user;
   String? searchResult;
   String? selectedRole;
   
  
  Future<void> signinCredentials(String email, String password,String name) async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      log("success");
      user = await FirebaseAuth.instance.currentUser;
      notifyListeners();

      log("the current User${user!.email.toString()}");
      log("the current emailis$email");
      if (user!.email == email) {
       
        log("message");
        Map<String, dynamic> data = {"email": email,"name":name,"id":user!.uid};
        try {
          await FirebaseFirestore.instance
              .collection(selectedRole!)
              .doc(user!.uid)
              .set(data);
          FirebaseAuth.instance.signOut();
        } on FirebaseException catch (ex) {
          log(ex.code);
        }
      }
    } on FirebaseAuthException catch (ex) {
      log(ex.message!.toUpperCase());
    }
  }
  

  Future<void> findHod(String hodEmail,String password) async {
    log("hod finding....");

    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('HOD')
          .where('email', isEqualTo: hodEmail)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        searchResult = 'HOD found!';
        notifyListeners();
        try{
          FirebaseAuth.instance.signInWithEmailAndPassword(email: hodEmail, password: password);
        }on FirebaseAuthException catch(ex)
        {
          log(ex.code);
        }


      } else {
        searchResult = 'HOD not found!';
        notifyListeners();
      }
    } catch (e) {
      searchResult = 'Error occurred: $e';
      notifyListeners();
    }
    log(searchResult.toString());
  }
   Future<void> findfaculty(String facultyMail,String password) async {
    log("faculty finding....");

    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('Faculty')
          .where('email', isEqualTo: facultyMail)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        searchResult = 'Faculty found!';
        notifyListeners();
        try{
          FirebaseAuth.instance.signInWithEmailAndPassword(email: facultyMail, password: password);
        }on FirebaseAuthException catch(ex)
        {
          log(ex.code);
        }


      } else {
        searchResult = 'Faculty not found!';
        notifyListeners();
      }
    } catch (e) {
      searchResult = 'Error occurred: $e';
      notifyListeners();
    }
    log(searchResult.toString());
  }
  Future<void> findPrincipal(String facultyMail,String password) async {
    log("Principal finding....");

    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('Principal')
          .where('email', isEqualTo: facultyMail)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        searchResult = 'principal found!';
        notifyListeners();
        try{
          FirebaseAuth.instance.signInWithEmailAndPassword(email: facultyMail, password: password);
        }on FirebaseAuthException catch(ex)
        {
          log(ex.code);
        }


      } else {
        searchResult = 'principal not found!';
        notifyListeners();
      }
    } catch (e) {
      searchResult = 'Error occurred: $e';
      notifyListeners();
    }
    log(searchResult.toString());
  }
  Future<void> findAdmin(String adminmail,String password) async {
    log("Admin finding....");

    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('admin')
          .where('email', isEqualTo: adminmail)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        searchResult = 'admin found!';
        notifyListeners();
        try{
          FirebaseAuth.instance.signInWithEmailAndPassword(email: adminmail, password: password);
        }on FirebaseAuthException catch(ex)
        {
          log(ex.code);
        }


      } else {
        searchResult = 'admin not found!';
        notifyListeners();
      }
    } catch (e) {
      searchResult = 'Error occurred: $e';
      notifyListeners();
    }
    log(searchResult.toString());
  }

  fetchYear()
  {
    
  }

}
