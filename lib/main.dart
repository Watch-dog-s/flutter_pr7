import 'package:flutter/material.dart';
import 'appRouter.dart';
import 'Services/notesService.dart';

void main() {
  final notesService = NotesService();
  runApp(MyApp(notesService: notesService));
}

class MyApp extends StatelessWidget {
  final NotesService notesService;
  const MyApp({super.key, required this.notesService});

  @override
  Widget build(BuildContext context) {
    final router = buildRouter(notesService);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      routerConfig: router,
    );
  }
}