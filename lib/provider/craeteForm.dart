import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateForm extends ChangeNotifier {
  String? selectedYear;
  String? selectedBranc;
  String? selectedSem;
  String? selectedsubject;
  String? selectedFaculty;
  List<String> feedbackList = [];
  List<String> qstnList = [
    "Knowledge of the Teacher",
    "Clarity and Understandability of teachers explanations",
    "Teachers willingness to help",
    "Teachers ability to organize lectures",
    "overall teaching effectiveness"
  ];

  List<String> qustnList2 = [
    "Approximate % of classes not engaged by teacher",
    "whether the teacher  dictates notes only without explanation ",
    "speed of presentation ",
    "Does the teacher encourage questioning",
    "behavior of  the teacher ",
    "sincerity of the teacher"
  ];
  void addBranchesToFirestore(
      List<String> branches, String selected, String selectedto) async {
    log("page of creating branch....");
    log("..................${branches.toString()}");
    Map<String, dynamic> data = {};
    Map<String, dynamic> data2 = {};
    try {
      // Initialize Firestore
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Create a reference to the branches collection

      // Add each branch to Firestore
      for (int i = 0; i < branches.length; i++) {
        data['branch'] = branches[i];
        await firestore
            .collection("feedback")
            .doc('$selected-$selectedto')
            .collection("Branch")
            .doc(branches[i])
            .set(data);
        for (int j = 1; j < 9; j++) {
          data2["sem"] = "s$j";
          await firestore
              .collection("feedback")
              .doc('$selected-$selectedto')
              .collection("Branch")
              .doc(branches[i])
              .collection("sem")
              .doc("s$j")
              .set(data2);
        }
      }
      Map<String, dynamic> year = {"year": '$selected-$selectedto'};
      firestore.collection('feedback').doc('$selected-$selectedto').set(year);

      // Print success message
      print('Branches added to Firestore');
    } catch (error) {
      // Print error message
      print('Error adding branches to Firestore: $error');
    }
  }

  Future<QuerySnapshot> fetchBranch() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("feedback")
        .doc(selectedYear)
        .collection("Branch")
        .get();
    notifyListeners();

    return querySnapshot;
  }

  Future<QuerySnapshot> fetchyear() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection("feedback").get();
    return querySnapshot;
  }

  Future<QuerySnapshot> fetchsem() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("feedback")
        .doc(selectedYear)
        .collection("Branch")
        .doc(selectedBranc)
        .collection("sem")
        .get();

    return querySnapshot;
  }

  Future<void> addsubjects(List<String> subjects) async {
    DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance
        .collection("feedback")
        .doc(selectedYear)
        .collection("Branch")
        .doc(selectedBranc)
        .collection("sem")
        .doc(selectedSem)
        .get();

    Map<String, dynamic> oldata =
        documentSnapshot.data() as Map<String, dynamic>;
    log("length of old data ${oldata.length.toString()}");
    int oldlength = oldata.length;
    if (oldata.length == 1) {
      Map<String, dynamic> data = {};
      for (int i = 0; i < subjects.length; i++) {
        data["subject${i + 1}"] = subjects[i];
      }
      FirebaseFirestore.instance
          .collection("feedback")
          .doc(selectedYear)
          .collection("Branch")
          .doc(selectedBranc)
          .collection("sem")
          .doc(selectedSem)
          .update(data);
    } else {
      Map<String, dynamic> data = {};
      int j = 0;
      for (int i = oldlength; i < subjects.length + oldlength; i++) {
        data["subject$i"] = subjects[j];
        j = j + 1;
        notifyListeners();
      }

      FirebaseFirestore.instance
          .collection("feedback")
          .doc(selectedYear)
          .collection("Branch")
          .doc(selectedBranc)
          .collection("sem")
          .doc(selectedSem)
          .update(data);
    }
  }

  Future<DocumentSnapshot> fetchsubjcts() async {
    DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance
        .collection("feedback")
        .doc(selectedYear)
        .collection("Branch")
        .doc(selectedBranc)
        .collection("sem")
        .doc(selectedSem)
        .get();
    return documentSnapshot;
  }

  Future<QuerySnapshot> fetchFaculty() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection("Faculty").get();
    return querySnapshot;
  }

  Future<void> addSubandfaculty() async {
    try {
      Map<String, dynamic> data = {
        "name": selectedFaculty.toString(),
        "subject": selectedsubject.toString()
      };
      await FirebaseFirestore.instance
          .collection(selectedYear.toString())
          .doc(selectedsubject.toString())
          .set(data);

      Map<String, dynamic> data2 = {
        "unable to judge": 0,
        "poor": 0,
        "fair": 0,
        "good": 0,
        "Excellent": 0,
        "total": 0
      };

      for (int i = 0; i < qstnList.length; i++) {
        data2["qstn"] = qstnList[i];
        await FirebaseFirestore.instance
            .collection(selectedYear.toString())
            .doc(selectedsubject.toString())
            .collection(selectedsubject.toString())
            .doc(qstnList[i].toString())
            .set(data2);
      }
      Map<String, dynamic> data3 = {};

      for (int i = 0; i < qustnList2.length; i++) {
        
        if (i == 0) {
          data3 = {
            "Unable to judge": 0,
            "More than 25%": 0,
            "10-25%": 0,
            "less than 10%": 0,
            "total": 0
          };
        }
        if (i == 1) {
          data3 = {"Unable to judge": 0, "Yes": 0, "No": 0, "total": 0};
        }

        if (i == 2) {
          data3 = {
            "Unable to judge": 0,
            "Too fast": 0,
            "Too slow": 0,
            "Just right": 0,
            "total": 0
          };
        }
        if (i == 3) {
          data3 = {
            "Unable to judge": 0,
            "No": 0,
            "Sometimes": 0,
            "Yes": 0,
            "total": 0
          };
        }

        if (i == 4) {
          data3 = {
            "Unable to judge": 0,
            "unpleasant": 0,
            "indiffrent": 0,
            "pleasant": 0,
            "total": 0
          };
        }
        if (i == 5) {
          data3 = {
            "Unable to judge": 0,
            "Not sincere": 0,
            "Sincere": 0,
            "total": 0
          };
        }
        data3["qstn"] = qustnList2[i];
         log(data3.toString());

        await FirebaseFirestore.instance
            .collection(selectedYear.toString())
            .doc(selectedsubject.toString())
            .collection(selectedsubject.toString())
            .doc(qustnList2[i].toString())
            .set(data3);
      }

     QuerySnapshot querySnapshot=await FirebaseFirestore.instance.collection("Faculty").where("name",isEqualTo: selectedFaculty).get();

     if(querySnapshot.docs.isNotEmpty)
     {
      DocumentSnapshot documentSnapshot=querySnapshot.docs[0];
      log(documentSnapshot["email"]);
      await FirebaseFirestore.instance.collection("Faculty").doc(documentSnapshot["id"]).collection(selectedYear.toString()).doc(selectedsubject).set({"subject":selectedsubject});
     }

    } on FirebaseException catch (ex) {
      log(ex.code);
    }
  }
}
