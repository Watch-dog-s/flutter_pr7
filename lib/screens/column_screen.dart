import 'package:flutter/material.dart';
import 'package:flutter_pr7/screens/AboutMe.dart';

import '../models/Note.dart';
import 'IconsListScreen.dart';
import 'ListViewScreen.dart';
import 'ListViewSeparatedScreen.dart';




class ColumnScreen extends StatefulWidget {
  const ColumnScreen({super.key});

  @override
  State<ColumnScreen> createState() => _ColumnScreenState();
}

class _ColumnScreenState extends State<ColumnScreen> {
  int _currentIndex = 0;

  // Общий список заметок для всех экранов
  List<Note> notes = [
    Note(number: 1, description: 'Первая заметка'),
    Note(number: 2, description: 'Вторая заметка'),
    Note(number: 3, description: 'Третья заметка'),
    Note(number: 4, description: 'Четвертая заметка'),
    Note(number: 5, description: 'Пятая заметка'),
  ];

  void _addNote() {
    setState(() {
      int maxNumber = notes.isEmpty ? 0 : notes.map((e) => e.number).reduce((a, b) => a > b ? a : b);
      notes.add(Note(
        number: maxNumber + 1,
        description: 'Новая заметка',
      ));
    });
  }


  void _removeNote(String noteId) {
    setState(() {
      notes.removeWhere((note) => note.id == noteId);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Создаем экраны с общими данными
    final List<Widget> _screens = [
      NotesColumn_screen(
        notes: notes,
        onAddNote: _addNote,
        onRemoveNote: _removeNote,
      ),
      ListViewScreen(
        notes: notes,
        onAddNote: _addNote,
        onRemoveNote: _removeNote,
      ),
      ListViewSeparatedScreen(
        notes: notes,
        onAddNote: _addNote,
        onRemoveNote: _removeNote,
      ),
      SettingsScreen(
      ),
      AboutMeScreen(),
    ];

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Column',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'ListView',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.view_list),
            label: 'ListView.separated',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            ),

          BottomNavigationBarItem(
            icon: Icon(Icons.adb),
            label: 'AboutMe',
          ),

        ],
      ),
    );
  }
}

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