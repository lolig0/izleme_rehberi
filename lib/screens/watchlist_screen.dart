import 'package:flutter/material.dart';
import '../data/mock_media.dart';
import '../data/store.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import '../widgets/type_filter_chips.dart';
import 'edit_entry_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});
  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  MediaType? type;

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('İzleme Listem'),
            bottom: TabBar(tabs: [for (final s in WatchStatus.values) Tab(text: s.label)]),
          ),
          body: Column(children: [
            TypeFilterChips(selected: type, onChanged: (t) => setState(() => type = t)),
            Expanded(
              child: ListenableBuilder(
                listenable: store,
                builder: (context, _) => TabBarView(children: [
                  for (final s in WatchStatus.values)
                    ListView(children: [
                      for (final m in mockMedia)
                        if (store.entries[m.id]?.status == s && (type == null || m.type == type))
                          MediaCard(
                            item: m,
                            trailing: TextButton(
                              child: const Text('Düzenle'),
                              onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => EditEntryScreen(item: m))),
                            ),
                          ),
                    ]),
                ]),
              ),
            ),
          ]),
        ),
      );
}
