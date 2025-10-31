import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../Services/notesService.dart';


class NotesColumn_screen extends StatelessWidget {
  final NotesService notesService;
  const NotesColumn_screen({super.key, required this.notesService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Column'),
        leading: BackButton(onPressed: () => context.pop()),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: notesService.addNote,
          ),
        ],
      ),
      body: Column(
        children: [
          for (int i = 0; i < notesService.notes.length; i++)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  leading: Text('${notesService.notes[i].number}'),
                  title: Text(notesService.notes[i].description),
                  onTap: () {
                    notesService.removeNote(notesService.notes[i].id);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}