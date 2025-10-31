import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../Services/notesService.dart';
import '../appRouter.dart';
import 'AboutMe.dart';
import 'IconsListScreen.dart';
import 'ListViewScreen.dart';
import 'ListViewSeparatedScreen.dart';
import 'NotesColumnScreen.dart';




class HomeScreen extends StatelessWidget {
  final NotesService notesService;
  const HomeScreen({super.key, required this.notesService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главный экран'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Навигация по приложению',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildNavigationCard(
                    context,
                    title: 'Column',
                    subtitle: 'Отображение заметок в Column',
                    icon: Icons.view_column,
                    routeName: Routes.column,
                  ),
                  _buildNavigationCard(
                    context,
                    title: 'List View',
                    subtitle: 'Отображение заметок в ListView',
                    icon: Icons.list,
                    routeName: Routes.listView,
                  ),
                  _buildNavigationCard(
                    context,
                    title: 'List View Separated',
                    subtitle: 'Отображение заметок в ListView.separated',
                    icon: Icons.view_list,
                    routeName: Routes.listViewSeparated,
                  ),
                  _buildNavigationCard(
                    context,
                    title: 'Настройки',
                    subtitle: 'Настройки приложения',
                    icon: Icons.settings,
                    routeName: Routes.settings,
                  ),
                  _buildNavigationCard(
                    context,
                    title: 'О разработчике',
                    subtitle: 'Контактная информация',
                    icon: Icons.person,
                    routeName: Routes.about,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required String routeName,
      }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Theme.of(context).primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          context.push(routeName); // Вертикальный переход
        },
      ),
    );
  }
}





//
// import '../models/Note.dart';
// import 'AboutMe.dart';
// import 'IconsListScreen.dart';
// import 'ListViewScreen.dart';
// import 'ListViewSeparatedScreen.dart';
// import 'column_screen.dart';
//
// class ColumnScreen extends StatefulWidget {
//   const ColumnScreen({super.key});
//
//   @override
//   State<ColumnScreen> createState() => _ColumnScreenState();
// }
//
// class _ColumnScreenState extends State<ColumnScreen> {
//   int _currentIndex = 0;
//
//   // Общий список заметок для всех экранов
//   List<Note> notes = [
//     Note(number: 1, description: 'Первая заметка'),
//     Note(number: 2, description: 'Вторая заметка'),
//     Note(number: 3, description: 'Третья заметка'),
//     Note(number: 4, description: 'Четвертая заметка'),
//     Note(number: 5, description: 'Пятая заметка'),
//   ];
//
//   void _addNote() {
//     setState(() {
//       int maxNumber = notes.isEmpty ? 0 : notes.map((e) => e.number).reduce((a, b) => a > b ? a : b);
//       notes.add(Note(
//         number: maxNumber + 1,
//         description: 'Новая заметка',
//       ));
//     });
//   }
//
//   void _removeNote(String noteId) {
//     setState(() {
//       notes.removeWhere((note) => note.id == noteId);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Главный экран'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Заголовок
//             const Text(
//               'Навигация по приложению',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20),
//
//             // Карточки навигации
//             Expanded(
//               child: ListView(
//                 children: [
//                   _buildNavigationCard(
//                     context,
//                     title: 'Column',
//                     subtitle: 'Отображение заметок в Column',
//                     icon: Icons.view_column,
//                     screen: NotesColumn_screen(
//                       notes: notes,
//                       onAddNote: _addNote,
//                       onRemoveNote: _removeNote,
//                     ),
//                   ),
//
//                   _buildNavigationCard(
//                     context,
//                     title: 'List View',
//                     subtitle: 'Отображение заметок в ListView',
//                     icon: Icons.list,
//                     screen: ListViewScreen(
//                       notes: notes,
//                       onAddNote: _addNote,
//                       onRemoveNote: _removeNote,
//                     ),
//                   ),
//
//                   _buildNavigationCard(
//                     context,
//                     title: 'List View Separated',
//                     subtitle: 'Отображение заметок в ListView.separated',
//                     icon: Icons.view_list,
//                     screen: ListViewSeparatedScreen(
//                       notes: notes,
//                       onAddNote: _addNote,
//                       onRemoveNote: _removeNote,
//                     ),
//                   ),
//
//                   _buildNavigationCard(
//                     context,
//                     title: 'Настройки',
//                     subtitle: 'Настройки приложения',
//                     icon: Icons.settings,
//                     screen: const SettingsScreen(),
//                   ),
//
//                   _buildNavigationCard(
//                     context,
//                     title: 'О разработчике',
//                     subtitle: 'Контактная информация',
//                     icon: Icons.person,
//                     screen: const AboutMeScreen(),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavigationCard(
//       BuildContext context, {
//         required String title,
//         required String subtitle,
//         required IconData icon,
//         required Widget screen,
//       }) {
//     return Card(
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       child: ListTile(
//         leading: Icon(icon, size: 32, color: Theme.of(context).primaryColor),
//         title: Text(
//           title,
//           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(subtitle),
//         trailing: const Icon(Icons.arrow_forward_ios),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => screen),
//           );
//         },
//       ),
//     );
//   }
// }
