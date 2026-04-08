import 'package:notes_app/core/db/database_helper.dart';
import 'package:notes_app/features/notes/data/models/note_model.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:notes_app/features/notes/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  final dbHelper = DatabaseHelper.instance;

  @override
  Future<List<Note>> getNotes() async {
    // TODO: implement getNotes
    final db = await dbHelper.database;
    final result = await db.query('notes');
    return result.map((e) => NoteModel.fromMap(e)).toList();
  }

  @override
  Future<void> addNote(Note note) async {
    // TODO: implement addNote
    final db = await dbHelper.database;
    await db.insert(
      'notes',
      NoteModel(title: note.title, content: note.content).toMap(),
    );
  }

  @override
  Future<void> deleteNote(int id) async {
    // TODO: implement deleteNote
    final db = await dbHelper.database;
    await db.delete('notes', where: 'id=?', whereArgs: [id]);
  }
}
