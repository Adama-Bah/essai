

import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String subject;
  final String speaker;
  final String avatar;
  final String type;
  final Timestamp date;


  Event({
    required this.subject,
    required this.speaker,
    required this.avatar,
    required this.type,
    required this.date
  });

  factory Event.fromData(dynamic data) {
    final map = data.data() as Map<String, dynamic>; // conversion sûre

    return Event(
      subject: map['subject'] ?? 'Sujet inconnu',
      speaker: map['speaker'] ?? 'Orateur inconnu',
      avatar: map['avatar']?.toString().toLowerCase() ?? 'default',
      type: map['type'] ?? 'Inconnu',
      date: map['date'] ?? Timestamp.now(),
    );
  }
}