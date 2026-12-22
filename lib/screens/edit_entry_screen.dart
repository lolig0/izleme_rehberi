import 'package:flutter/material.dart';
import '../data/store.dart';
import '../models/media_item.dart';

class EditEntryScreen extends StatefulWidget {
  final MediaItem item;
  const EditEntryScreen({super.key, required this.item});
  @override
  State<EditEntryScreen> createState() => _EditEntryScreenState();
}

class _EditEntryScreenState extends State<EditEntryScreen> {
  late final entry = store.entries[widget.item.id]!;
  late WatchStatus status = entry.status;
  late int stars = entry.stars;
  late final note = TextEditingController(text: entry.note);

  @override
  void dispose() {
    note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kaydı Düzenle')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text(widget.item.title, style: Theme.of(context).textTheme.titleLarge),
          DropdownButtonFormField<WatchStatus>(
            initialValue: status,
            items: [
              for (final s in WatchStatus.values)
                DropdownMenuItem(value: s, child: Text(s.label)),
            ],
            onChanged: (v) => status = v!,
          ),
          Row(children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                icon: Icon(i <= stars ? Icons.star : Icons.star_border),
                onPressed: () => setState(() => stars = i),
              ),
          ]),
          TextFormField(
            controller: note,
            maxLines: 4,
            maxLength: 200,
            decoration: const InputDecoration(labelText: 'Kişisel not'),
          ),
          ElevatedButton(
            child: const Text('Kaydet'),
            onPressed: () {
              entry.stars = stars;
              entry.note = note.text.trim();
              store.setStatus(widget.item.id, status);
              Navigator.pop(context);
            },
          ),
          OutlinedButton(
            child: const Text('Kaydı sil'),
            onPressed: () {
              store.remove(widget.item.id);
              Navigator.pop(context);
            },
          ),
        ]),
      );
}
