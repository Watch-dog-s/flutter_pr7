import 'package:flutter/material.dart';



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Главный разработчик',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Телефон: ............'),
            SizedBox(height: 10),
            Text('Email: developer@example.com'),
            SizedBox(height: 10),
            Text('GitHub: github.com/developer'),
          ],
        ),
      ),
    );
  }
}