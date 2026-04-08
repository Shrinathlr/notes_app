import 'package:notes_app/features/notes/data/repositories/note_repository_impl.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:riverpod/legacy.dart';

final noteProvider = StateNotifierProvider<NoteNotifier, List<Note>>((ref) {
  return NoteNotifier();
});

class NoteNotifier extends StateNotifier<List<Note>> {
  final repo = NoteRepositoryImpl();

  NoteNotifier() : super([]) {
    loadNotes();
  }

  Future<void> loadNotes() async {
    state = await repo.getNotes();
  }

  Future<void> addNote(String title, String content) async {
    await repo.addNote(Note(title: title, content: content));
    loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await repo.deleteNote(id);
    loadNotes();
  }
}
