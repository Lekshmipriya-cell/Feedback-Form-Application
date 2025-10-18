import 'package:feedback/provider/craeteForm.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

import 'package:provider/provider.dart';

class feedbackAmin extends StatefulWidget {
  const feedbackAmin({Key? key});

  @override
  State<feedbackAmin> createState() => _feedbackAminState();
}

class _feedbackAminState extends State<feedbackAmin> {
  int? selectedYear;
  int? selectToyear;
  int currentStep = 0;

  List<int> years =
      List.generate(30, (index) => (DateTime.now().year - 4) + index);
  List<TextEditingController> _branchControllers = [TextEditingController()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Year'),
      ),
      body: Stepper(
        currentStep: currentStep,
        onStepContinue: () {
          if (currentStep < 1) {
            setState(() {
              currentStep += 1;
              log(currentStep.toString());
            });
          } else {
            // _branchControllers.forEach((element) {
            //   log(element.text);

             
            // });
             Provider.of<CreateForm>(context, listen: false)
                  .addBranchesToFirestore(
                      _branchControllers
                          .map((controller) => controller.text)
                          .toList(),
                      selectedYear.toString(),
                      selectToyear.toString());
          }
        },
        onStepCancel: () {
          if (currentStep > 0) {
            setState(() {
              currentStep -= 1;
            });
          }
        },
        steps: [
          Step(
            title: const Text("Select batch"),
            content: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DropdownButton<int>(
                      hint: const Text('Select Year'),
                      value: selectedYear,
                      onChanged: (newValue) {
                        setState(() {
                          selectedYear = newValue;
                          log(selectedYear.toString());
                        });
                      },
                      items: years.map((int year) {
                        return DropdownMenuItem<int>(
                          value: year,
                          child: Text('$year'),
                        );
                      }).toList(),
                    ),
                    const Text("  to   "),
                    DropdownButton<int>(
                      hint: const Text('Select Year'),
                      value: selectToyear,
                      onChanged: (newValue) {
                        setState(() {
                          selectToyear = newValue;
                          log(selectToyear.toString());
                        });
                      },
                      items: years.map((int year) {
                        return DropdownMenuItem<int>(
                          value: year,
                          child: Text('$year'),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Step(
            title: const Text("Create Branches"),
            content: Column(
              children: [
                // Display existing text fields
                ..._branchControllers.asMap().entries.map((entry) {
                  return Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: entry.value,
                          decoration: InputDecoration(
                            labelText: 'Branch ${entry.key + 1}',
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          setState(() {
                            _branchControllers.removeAt(entry.key);
                          });
                        },
                      ),
                    ],
                  );
                }).toList(),
                SizedBox(height: 20),
                // Button to add more text fields
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _branchControllers.add(TextEditingController());
                    });
                  },
                  child: Text('Add Branch'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
