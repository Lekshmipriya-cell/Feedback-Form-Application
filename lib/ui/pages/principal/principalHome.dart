import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PrincipalHome extends StatefulWidget {
  const PrincipalHome({super.key});

  @override
  State<PrincipalHome> createState() => _PrincipalHomeState();
}

class _PrincipalHomeState extends State<PrincipalHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Principal page"),),
      body: Center(child: ElevatedButton(onPressed: ()
      {
        FirebaseAuth.instance.signOut();
      }
      
      , child: Text("log out")),),
    );
  }
}