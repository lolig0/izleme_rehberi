import 'package:flutter/material.dart';
import '../data/mock_media.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import '../widgets/type_filter_chips.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  String? category;
  MediaType? type;

  @override
  Widget build(BuildContext context) {
    final results = mockMedia.where((m) =>
        m.title.toLowerCase().contains(query.toLowerCase()) &&
        (type == null || m.type == type) &&
        (category == null || m.category == category));
    return Scaffold(
      appBar: AppBar(title: const Text('Arama / Liste')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search), hintText: 'İçerik ara…'),
            onChanged: (v) => setState(() => query = v),
          ),
        ),
        TypeFilterChips(selected: type, onChanged: (t) => setState(() => type = t)),
        DropdownButton<String?>(
          value: category,
          items: [
            const DropdownMenuItem(value: null, child: Text('Tüm kategoriler')),
            for (final c in mockMedia.map((m) => m.category).toSet())
              DropdownMenuItem(value: c, child: Text(c)),
          ],
          onChanged: (v) => setState(() => category = v),
        ),
        Expanded(
          child: ListView(children: [for (final m in results) MediaCard(item: m)]),
        ),
      ]),
    );
  }
}
