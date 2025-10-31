import 'package:flutter/material.dart';
import '../Services/notesService.dart';
import '../models/Note.dart';



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class ListViewScreen extends StatelessWidget {
  final NotesService notesService;
  const ListViewScreen({super.key, required this.notesService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView'),
        leading: BackButton(onPressed: () => context.pop()),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: notesService.addNote,
          ),
        ],
      ),
      body: ListView(
        children: [
          for (int i = 0; i < notesService.notes.length; i++)
            Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Text('${notesService.notes[i].number}'),
                title: Text(notesService.notes[i].description),
                onTap: () {
                  notesService.removeNote(notesService.notes[i].id);
                },
              ),
            ),
        ],
      ),
    );
  }
}