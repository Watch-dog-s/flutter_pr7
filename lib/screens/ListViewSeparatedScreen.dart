
import 'package:flutter/material.dart';
import '../models/Note.dart';



class ListViewSeparatedScreen extends StatelessWidget {
  final List<Note> notes;
  final VoidCallback onAddNote;
  final Function(String) onRemoveNote;

  const ListViewSeparatedScreen({
    super.key,
    required this.notes,
    required this.onAddNote,
    required this.onRemoveNote,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView.separated'),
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
      body: ListView.separated(
        itemCount: notes.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8.0),
        itemBuilder: (context, index) {
          final note = notes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ListTile(
              leading: Text('${note.number}'),
              title: Text(note.description),
              onTap: () {
                onRemoveNote(note.id);
              },
            ),
          );
        },
      ),
    );
  }
}