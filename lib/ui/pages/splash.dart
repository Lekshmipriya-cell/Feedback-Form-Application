import 'dart:async';
import 'dart:developer';

import 'package:feedback/provider/adminProvider.dart';
import 'package:feedback/ui/pages/Faculty/facultyHome.dart';
import 'package:feedback/ui/pages/admin/admin.dart';
import 'package:feedback/ui/pages/hod/Hodpage.dart';
import 'package:feedback/ui/pages/login.dart';
import 'package:feedback/ui/pages/principal/principalHome.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUser(context);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          "MIT",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  fetchUser(BuildContext context) async {
    log("sssssssss");
    if (FirebaseAuth.instance.currentUser != null) {
      await Provider.of<AdminProvider>(context, listen: false)
          .findAdmin(FirebaseAuth.instance.currentUser!.email.toString(), "");
      if (Provider.of<AdminProvider>(context, listen: false).searchResult ==
          "admin found!") {
        log("admin found");
        Timer(Duration(seconds: 2), () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => Admin(),
          ));
        });
      } else {
        log("admin is nulll");
        await Provider.of<AdminProvider>(context, listen: false)
            .findHod(FirebaseAuth.instance.currentUser!.email.toString(), "");

        if (Provider.of<AdminProvider>(context, listen: false).searchResult ==
            "HOD found!") {
          Timer(Duration(seconds: 2), () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => const Hodpage(),
            ));
          });
        } else {
          await Provider.of<AdminProvider>(context, listen: false)
              .findPrincipal(
                  FirebaseAuth.instance.currentUser!.email.toString(), "");

          if (Provider.of<AdminProvider>(context, listen: false).searchResult ==
              "principal found!") {
            Timer(Duration(seconds: 2), () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const PrincipalHome(),
              ));
            });
          } else {
            await Provider.of<AdminProvider>(context, listen: false)
                .findfaculty(
                    FirebaseAuth.instance.currentUser!.email.toString(), "");

            if (Provider.of<AdminProvider>(context, listen: false)
                    .searchResult ==
                "Faculty found!") {
              Timer(Duration(seconds: 2), () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const FacultyHome(),
                ));
              });
            } else {
              log("message");
            }
          }
        }
      }
    } else {
      log("signout...");
      Timer(Duration(seconds: 2), () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => LoginPage(),
        ));
      });
    }
  }
}
