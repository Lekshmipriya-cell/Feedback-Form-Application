import 'package:feedback/provider/adminProvider.dart';
import 'package:feedback/ui/pages/feedback/adminCreateBranch.dart';
import 'package:feedback/ui/pages/feedback/step1year.dart';
import 'package:feedback/ui/widgets/AddCredentials.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Admin extends StatelessWidget {
  const Admin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "admin",
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: ()

          {
           FirebaseAuth.instance.signOut();
          }, child:const Text("sign out")),
          ElevatedButton(onPressed: ()

          {
            Provider.of<AdminProvider>(context,listen: false).selectedRole="HOD";
             Navigator.of(context).push(MaterialPageRoute(builder:  (context) =>const AddCredentials(),));  
          }, child:const Text("add Hod")),


          ElevatedButton(onPressed: ()
          {
             Provider.of<AdminProvider>(context,listen: false).selectedRole="Faculty";
             Navigator.of(context).push(MaterialPageRoute(builder:  (context) =>const AddCredentials(),));  
          }, child:const Text("add Faculty")),
           ElevatedButton(onPressed: ()
          {
             Provider.of<AdminProvider>(context,listen: false).selectedRole="Principal";
             Navigator.of(context).push(MaterialPageRoute(builder:  (context) =>const AddCredentials(),));  
          }, child:const Text("add  Principal")),
           ElevatedButton(onPressed: ()
          {
            
             Navigator.of(context).push(MaterialPageRoute(builder:  (context) =>const feedbackAmin(),));  
          }, child:const Text("create branches")),
          ElevatedButton(onPressed: ()
          {
            Navigator.of(context).push(MaterialPageRoute(builder:  (context) =>const Step1(),));  
             
          }, child: Text("Create subjects"))

        ],
      ),
    ); 
  }
}
