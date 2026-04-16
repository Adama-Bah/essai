import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_field/date_field.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {

  final _formKey = GlobalKey <FormState>();

  final confNameController = TextEditingController();
  final speakerNameController = TextEditingController();
  String selectedConfType = 'talk';
  DateTime selectedConfDate = DateTime.now();

  @override
  void dispose() {
    super.dispose();

    confNameController.dispose();
    speakerNameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: Form(
        key: _formKey,
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Nom Conference',
                    hintText: 'Entrez le nom de la conférence',
                    border: OutlineInputBorder(),
                  ) ,
                  validator: (value){
                    if(value == null || value.isEmpty) {
                      return "Tu dois completer le texte";
                    }
                    return null;
                  },
                  controller: confNameController,
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Nom du speaker',
                    hintText: 'Entrez le nom du speaker',
                    border: OutlineInputBorder(),
                  ) ,
                  validator: (value){
                    if(value == null || value.isEmpty) {
                      return "Tu dois completer le texte";
                    }
                    return null;
                  },
                  controller: speakerNameController,
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: DropdownButtonFormField(
                    items: [
                      DropdownMenuItem(value: 'talk', child: Text("Talk show")),
                      DropdownMenuItem(value: 'demo', child: Text("Demo code ")),
                      DropdownMenuItem(value: 'partner', child: Text("Partner"))
                    ],
                    decoration: InputDecoration(
                      border: OutlineInputBorder()
                    ),
                    value: selectedConfType,
                    onChanged: (value){
                      setState(() {
                        selectedConfType = value!;
                      });
                    }
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: DateTimeFormField(
                  decoration: const InputDecoration(
                    labelText: 'Choisir une date',
                  ),
                  firstDate: DateTime.now().add(const Duration(days: 10)),
                  lastDate: DateTime.now().add(const Duration(days: 40)),
                  initialPickerDateTime: DateTime.now().add(const Duration(days: 20)),
                  onChanged: (DateTime? value) {
                    setState(() {
                      selectedConfDate = value!;
                    });
                  },
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final confName = confNameController.text;
                        final speakerName = speakerNameController.text;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Envoie en cours..."))
                        );
                        FocusScope.of(context).requestFocus(FocusNode());

                        //ajout dans la base de donnée
                       CollectionReference eventsRef = FirebaseFirestore.instance.collection("Events");
                       eventsRef.add({
                         'speaker': speakerName,
                         'date': selectedConfDate,
                         'subject': confName,
                         'type': selectedConfType,
                         'avatar': 'diar'
                       });
                      }
                    },
                    child: Text("Envoyer")

                ),
              )

            ],
          )
      ),
    );
  }
}

