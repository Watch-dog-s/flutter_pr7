

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final List<String> imageUrls = [
    'https://img.icons8.com/ios/50/settings.png',
    'https://cdn-icons-png.flaticon.com/512/5951/5951752.png',
    'https://static.thenounproject.com/png/125745-200.png',
    'https://cdn-icons-png.flaticon.com/512/5262/5262027.png',
    'https://static.vecteezy.com/system/resources/thumbnails/009/286/574/small_2x/foreign-language-line-icon-free-vector.jpg',
  ];

  final List<String> texts = [
    'Основные настройки',
    'Аккаунт',
    'Уведомления',
    'Тёмный режим',
    'Язык интерфейса',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
      ),
      body: ListView.builder(
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
            child: Row(
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrls[index],
                  width: 60,
                  height: 60,
                  placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                  const Icon(Icons.error, color: Colors.red, size: 40),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    texts[index],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, size: 18),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Открыто: ${texts[index]}')),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
