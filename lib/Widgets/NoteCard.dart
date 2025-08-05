import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  NoteCard({required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.all(8.0),
      child: ListTile(
        title: Text(note.title),
        subtitle: Text(note.description),
        onTap: onTap,  // Navigate to EditNoteScreen when tapped
      ),
    );
  }
}
