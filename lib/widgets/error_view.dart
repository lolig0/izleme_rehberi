import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const ErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: const Icon(Icons.error_outline),
          title: const Text('Bağlantı hatası! İçerikler yüklenemedi.'),
          trailing: TextButton(onPressed: onRetry, child: const Text('Tekrar dene')),
        ),
      );
}
