
import 'package:flutter/material.dart';
import '../Services/notesService.dart';
import 'package:go_router/go_router.dart';


class ListViewSeparatedScreen extends StatelessWidget {
  final NotesService notesService;

  const ListViewSeparatedScreen({
    super.key,
    required this.notesService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView.separated'),
        leading: BackButton(onPressed: () => context.pop()),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: notesService.addNote,
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: notesService.notes.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8.0),
        itemBuilder: (context, index) {
          final note = notesService.notes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ListTile(
              leading: Text('${note.number}'),
              title: Text(note.description),
              onTap: () {
                notesService.removeNote(note.id);
              },
            ),
          );
        },
      ),
    );
  }
}