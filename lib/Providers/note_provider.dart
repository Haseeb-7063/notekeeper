import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteProvider with ChangeNotifier {
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  // Create: Add a new note
  void addNote(Note note) {
    _notes.add(note);
    notifyListeners();  // Notify listeners that the list has changed
  }

  // Update: Update an existing note
  void updateNote(int index, Note updatedNote) {
    _notes[index] = updatedNote;
    notifyListeners();  // Notify listeners that the list has changed
  }

  // Delete: Remove a note from the list
  void deleteNote(int index) {
    _notes.removeAt(index);
    notifyListeners();  // Notify listeners that the list has changed
  }
}
