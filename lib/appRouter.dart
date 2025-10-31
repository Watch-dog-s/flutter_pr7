import 'package:flutter/material.dart';
import 'package:flutter_pr7/screens/HomeScreen.dart';
import 'package:flutter_pr7/screens/NotesColumnScreen.dart';
import 'package:go_router/go_router.dart';
import 'models/Note.dart';
import 'Services/notesService.dart';
import 'screens/AboutMe.dart';
import 'screens/IconsListScreen.dart';
import 'screens/ListViewScreen.dart';
import 'screens/ListViewSeparatedScreen.dart';

final class Routes {
  static const home = '/';
  static const column = '/column';
  static const listView = '/listview';
  static const listViewSeparated = '/listview-separated';
  static const settings = '/settings';
  static const about = '/about';
}

GoRouter buildRouter(NotesService notesService) {
  return GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        name: 'home',
        builder: (context, state) => HomeScreen(notesService: notesService),
      ),
      GoRoute(
        path: Routes.column,
        name: 'column',
        builder: (context, state) => NotesColumn_screen(notesService: notesService),
      ),
      GoRoute(
        path: Routes.listView,
        name: 'listView',
        builder: (context, state) => ListViewScreen(notesService: notesService),
      ),
      GoRoute(
        path: Routes.listViewSeparated,
        name: 'listViewSeparated',
        builder: (context, state) => ListViewSeparatedScreen(notesService: notesService),
      ),
      GoRoute(
        path: Routes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: Routes.about,
        name: 'about',
        builder: (context, state) => const AboutMeScreen(),
      ),
    ],
  );
}