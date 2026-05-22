import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/note.dart';
import '../services/database_helper.dart';

class NotesNotifier extends StateNotifier<List<Note>> {
  NotesNotifier() : super([]) {
    loadNotes();
  }

  // Fetch from database and update Riverpod state
  Future<void> loadNotes() async {
    final notes = await DatabaseHelper.instance.fetchAllNotes();
    state = notes;
  }

  // Add a new note to the DB and update UI state immediately
  Future<void> addNote(String title, String content) async {
    final newNote = Note(title: title, content: content);
    await DatabaseHelper.instance.insert(newNote);
    await loadNotes();
  }

  // Add this method inside the NotesNotifier class
  Future<void> deleteNote(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadNotes(); // Reloads notes from DB and updates the state
  }

  // Add this method inside the NotesNotifier class
  Future<void> updateNote(Note note) async {
    await DatabaseHelper.instance.update(note);
    await loadNotes(); // Refresh state to reflect edits on the home screen
  }
}

// Global provider instance
final notesProvider = StateNotifierProvider<NotesNotifier, List<Note>>((ref) {
  return NotesNotifier();
});
