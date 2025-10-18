import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Hodpage extends StatefulWidget {
  const Hodpage({super.key});

  @override
  State<Hodpage> createState() => _HodpageState();
}

class _HodpageState extends State<Hodpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Hod page"),),
      body: Center(child: ElevatedButton(onPressed: ()
      {
        FirebaseAuth.instance.signOut();
      }
      
      , child: Text("log out")),),
    );
  }
}