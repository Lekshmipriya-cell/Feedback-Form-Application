import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentProvider extends ChangeNotifier
{
  List<String>SELECTBATCH=[];
  List<String>SELECTBRANCH=[];
Future<void> fetchyear(List<String>batch) async {
  SELECTBATCH.clear();
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection("feedback").get();
  
         for(int i=0;i<querySnapshot.docs.length;i++)
         {
              DocumentSnapshot documentSnapshot=querySnapshot.docs[i];
              log(documentSnapshot["year"]);
              batch.add(documentSnapshot["year"]);
              SELECTBATCH=batch;
              notifyListeners();
         }
  log(batch.toString());
  }


   Future<void> fetchBranch(List<String>batch,String selectedYear) async {
  SELECTBRANCH.clear();
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection("feedback").doc(selectedYear).collection("Branch").get();
  
         for(int i=0;i<querySnapshot.docs.length;i++)
         {
              DocumentSnapshot documentSnapshot=querySnapshot.docs[i];
              log(documentSnapshot["branch"]);
              batch.add(documentSnapshot["branch"]);
              SELECTBRANCH =batch;
              notifyListeners();
         }
  log(batch.toString());
  }

  


}