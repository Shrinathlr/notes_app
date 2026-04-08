import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/features/notes/presentation/pages/add_note_page.dart';
import 'package:notes_app/features/notes/presentation/providers/note_provider.dart';

class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    final notes = ref.watch(noteProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (_, i) {
          final note = notes[i];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            trailing: IconButton(
              onPressed: () =>
                  ref.read(noteProvider.notifier).deleteNote(note.id!),
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddNotePage()),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
