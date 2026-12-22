import 'package:flutter/material.dart';
import '../data/mock_media.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import '../widgets/type_filter_chips.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MediaType? type;

  @override
  Widget build(BuildContext context) {
    final items = mockMedia.where((m) => type == null || m.type == type).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Ana Sayfa')),
      body: Column(children: [
        TypeFilterChips(selected: type, onChanged: (t) => setState(() => type = t)),
        Expanded(
          child: GridView.extent(
            maxCrossAxisExtent: 220,
            padding: const EdgeInsets.all(8),
            children: [
              for (final m in items)
                Card(
                  child: InkWell(
                    onTap: () => openDetail(context, m),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(children: [
                        const Expanded(child: Icon(Icons.movie, size: 56)),
                        Text(m.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text('${m.type.label} • ★ ${m.rating}'),
                      ]),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ]),
    );
  }
}
