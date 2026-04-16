import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/event_model.dart';


class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  @override
  Widget build(BuildContext context) {


    Future<void> showEventDetailsDialog(Event eventData) async {
      return showDialog<void>(
        context: context,
        barrierDismissible: true, // user must tap button!
        builder: (BuildContext context) {
          return AlertDialog(
            title:  Text('Conférence ${eventData.speaker}'),
            backgroundColor: Colors.grey,
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  Image.asset("assets/images/${eventData.avatar}.jpg", height: 180),
                   Text('Titre: ${eventData.subject}'),
                   Text('Speaker: ${eventData.speaker}'),
                   Text("Date de la conférence: ${DateFormat.yMd().add_Hms().format(eventData.date.toDate())}"),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton.icon(
                  onPressed: (){},
                  icon: Icon(Icons.calendar_month),
                  label: Text("Ajouter Calendrier")
              ),

              TextButton(
                child: const Text('Fermer'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    return Center(
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Events").orderBy('date').snapshots(),
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }

            if (!snapshot.hasData){
              return Text("Aucune conférence");
            }

            List<Event> events = [];
            snapshot.data!.docs.forEach((data){
              events.add(Event.fromData(data));
            });

            return ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                final avatar = event.avatar.toString().toLowerCase();
                final speaker = event.speaker;
                final Timestamp timestamp= event.date;
                final String date = DateFormat.yMd().add_jm().format(timestamp.toDate());
                final subject = event.subject;

                return Card(
                  child: ListTile(
                    leading: Image.asset("assets/images/$avatar.jpg"),
                    title: Text('$speaker ($date)'),
                    subtitle: Text('$subject'), 
                    trailing: IconButton(
                      icon: Icon(Icons.info),
                      onPressed: () { showEventDetailsDialog(event); },

                    ),
                  ),
                );

              },
            );


          } ,
        )
    );
  }
}
