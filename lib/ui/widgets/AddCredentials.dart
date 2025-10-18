import 'package:feedback/provider/adminProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddCredentials extends StatefulWidget {
  const AddCredentials({super.key});

  @override
  State<AddCredentials> createState() => _AddCredentialsState();
}

class _AddCredentialsState extends State<AddCredentials> {
  TextEditingController email=TextEditingController();
   TextEditingController password=TextEditingController();
   TextEditingController name=TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return   Scaffold(body: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(controller: email,
          decoration:const InputDecoration(border: OutlineInputBorder()),),
      ),
       Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(controller:  password,
          decoration:const InputDecoration(border: OutlineInputBorder()),),
      ),
       Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(controller:  name,
          decoration:const InputDecoration(border: OutlineInputBorder()),),
      ),

      Padding(padding:const EdgeInsets.all(19)
    ,child: ElevatedButton(onPressed: ()
    {
        Provider.of<AdminProvider>(context,listen: false).signinCredentials (email.text.trim(), password.text.trim(),name.text.trim());
        
    }, child: Text("create account for ${Provider.of<AdminProvider>(context).selectedRole}")),  
      )

    ],),);
  }
}