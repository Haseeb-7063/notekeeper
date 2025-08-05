import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../models/note.dart';

class AddNoteScreen extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Note')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: 'Description'),
            ),
            ElevatedButton(
              onPressed: () {
                final note = Note(
                  title: titleController.text,
                  description: descriptionController.text,
                );
                // Add the new note to the provider
                Provider.of<NoteProvider>(context, listen: false).addNote(note);
                Navigator.pop(context);  // Go back to the Home Screen
              },
              child: Text('Save Note'),
            ),
          ],
        ),
      ),
    );
  }
}
