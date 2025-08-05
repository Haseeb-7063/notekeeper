import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../models/note.dart';

class EditNoteScreen extends StatelessWidget {
  final int index;
  final Note note;
  final TextEditingController titleController;
  final TextEditingController descriptionController;

  EditNoteScreen({required this.index, required this.note})
      : titleController = TextEditingController(text: note.title),
        descriptionController = TextEditingController(text: note.description);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Note')),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    final updatedNote = Note(
                      title: titleController.text,
                      description: descriptionController.text,
                    );
                    // Update the note in the provider
                    Provider.of<NoteProvider>(context, listen: false)
                        .updateNote(index, updatedNote);
                    Navigator.pop(context);  // Go back to the Home Screen
                  },
                  child: Text('Update'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Delete the note from the provider
                    Provider.of<NoteProvider>(context, listen: false)
                        .deleteNote(index);
                    Navigator.pop(context);  // Go back to the Home Screen
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,  // Button color for delete
                  ),
                  child: Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
