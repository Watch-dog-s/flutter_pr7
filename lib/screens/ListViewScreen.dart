import 'package:flutter/material.dart';
import '../models/Note.dart';




class ListViewScreen extends StatelessWidget {
  final List<Note> notes;
  final VoidCallback onAddNote;
  final Function(String) onRemoveNote;

  const ListViewScreen({
    super.key,
    required this.notes,
    required this.onAddNote,
    required this.onRemoveNote,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 100.0),
            child: IconButton(
              icon: const Icon(Icons.add),
              onPressed: onAddNote,
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (int i = 0; i < notes.length; i++)
            Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Text('${notes[i].number}'),
                title: Text(notes[i].description),
                onTap: () {
                  onRemoveNote(notes[i].id);
                },
              ),
            ),
        ],
      ),
    );
  }
}