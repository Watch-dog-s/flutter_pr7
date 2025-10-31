import 'package:flutter/material.dart';
import 'package:flutter_pr7/screens/AboutMe.dart';

import '../models/Note.dart';




class NotesColumn_screen extends StatelessWidget {
  final List<Note> notes;
  final VoidCallback onAddNote;
  final Function(String) onRemoveNote;

  const NotesColumn_screen({
    super.key,
    required this.notes,
    required this.onAddNote,
    required this.onRemoveNote,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Column'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: onAddNote,
          ),
        ],
      ),
      body: Column(
        children: [
          for (int i = 0; i < notes.length; i++)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  leading: Text('${notes[i].number}'),
                  title: Text(notes[i].description),
                  onTap: () {
                    onRemoveNote(notes[i].id);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}