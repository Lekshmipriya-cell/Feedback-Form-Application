import 'dart:developer';

import 'package:feedback/provider/StudentProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signup extends StatefulWidget {
   Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
    String selectedBatch="";

    String selectedBranch="";

    var dropList1=["one","two",""];
    List<String>batch=[""];
    List<String>batch2=[""];

    var dropList2=[""];

    int currentStep=0;
    @override
  void initState() {
    // TODO: implement initState
    super.initState();
     Provider.of<StudentProvider>(context,listen: false).fetchyear(batch);
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title:const Text('Signup'),
        ),
        body:Stepper(
          currentStep: currentStep,
          onStepContinue: ()async {
            if(currentStep<2)
            {
              setState(() {
                  currentStep+=1;
                    log("goto 1st");
                 
                  log(Provider.of<StudentProvider>(context,listen: false).SELECTBATCH.toString());
              dropList1=Provider.of<StudentProvider>(context,listen: false).SELECTBATCH;
              });
            
            }
            if(currentStep>1)
            {
               await  Provider.of<StudentProvider>(context,listen: false).fetchBranch(batch2, selectedBatch);
                setState(() {
                dropList2=Provider.of<StudentProvider>(context,listen: false).SELECTBRANCH;
              });
                log("currentstep is > 1");
            }
           
            

            else{
              // Provider.of<StudentProvider>(context,listen: false).fetchyear(batch);
            }
          },
          onStepCancel: ()
          {
              if(  currentStep>0)
              {
                   setState(() {
                     currentStep-=1;
                   });
              }   
          },
          steps: [Step(title: Text("Enter your details"), content: Column(children: [

            TextField(decoration: InputDecoration(labelText: "Enter your name"),),
            TextField(decoration: InputDecoration(labelText: "Email"),),
            TextField(decoration: InputDecoration(labelText: "password"),)
          ],)),
        Step(title:const Text("Select your Batch "), content:
        DropdownButton<String>(
          hint: Text('Select an option'), // Placeholder
          value: selectedBatch,
          onChanged: (String? newValue) {
            // When a new option is selected
            setState(() {
              selectedBatch = newValue!;
            });
           

             
         
          },
          items: Provider.of<StudentProvider>(context,listen: false).SELECTBATCH .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        )
        
         ),
         Step(title: const Text("Select your branch"), content:
          Center(
          child: DropdownButton<String>(
            hint: const Text('Select an option'), // Placeholder
            value: selectedBranch,
            onChanged: (String? newValue)async {
              // When a new option is selected
              setState(() {
                selectedBranch = newValue!;
                  
              });
              log("haiiiii");
                
              
            },
            items:  Provider.of<StudentProvider>(context,listen: false).SELECTBRANCH .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ))
        ]) ,
      );
    
  }
}
