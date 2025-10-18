import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FacultyHome extends StatefulWidget {
  const FacultyHome({super.key});

  @override
  State<FacultyHome> createState() => _FacultyHomeState();
}

class _FacultyHomeState extends State<FacultyHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(" Faculty page"),),
      body: Center(child: ElevatedButton(onPressed: ()
      {
        FirebaseAuth.instance.signOut();
      }
      
      , child: Text("log out")),),
    );
  }
}