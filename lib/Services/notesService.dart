import '../../models/Note.dart';

class NotesService {
  List<Note> notes = [
    Note(number: 1, description: 'Первая заметка'),
    Note(number: 2, description: 'Вторая заметка'),
    Note(number: 3, description: 'Третья заметка'),
    Note(number: 4, description: 'Четвертая заметка'),
    Note(number: 5, description: 'Пятая заметка'),
  ];

  void addNote() {
    int maxNumber = notes.isEmpty ? 0 : notes.map((e) => e.number).reduce((a, b) => a > b ? a : b);
    notes.add(Note(
      number: maxNumber + 1,
      description: 'Новая заметка',
    ));
  }

  void removeNote(String noteId) {
    notes.removeWhere((note) => note.id == noteId);
  }
}