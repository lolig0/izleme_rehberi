import 'package:flutter/material.dart';
import '../data/store.dart';
import '../widgets/error_view.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ayarlar')),
        body: ListenableBuilder(
          listenable: store,
          builder: (context, _) => ListView(children: [
            SwitchListTile(
              title: const Text('Karanlık mod'),
              value: store.dark,
              onChanged: store.setDark,
            ),
            const ListTile(title: Text('Hata durumu örneği')),
            ErrorView(
              onRetry: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tekrar deneniyor (örnek)'))),
            ),
          ]),
        ),
      );
}
