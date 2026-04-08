import 'package:notes_app/features/notes/domain/entities/note.dart';

class NoteModel extends Note {
  NoteModel({super.id, required super.title, required super.content});

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'],
      title: map['title'],
      content: map['content'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'content': content};
  }
}
