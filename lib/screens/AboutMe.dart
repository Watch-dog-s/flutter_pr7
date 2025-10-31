import 'package:flutter/material.dart';


class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Абдюханов Марат'),
            Text('Главный разработчки'),
            Text('Телефон: ............'),
          ],
        ),
      ),
    );
  }
}
