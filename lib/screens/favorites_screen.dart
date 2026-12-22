import 'package:flutter/material.dart';
import '../data/mock_media.dart';
import '../data/store.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import '../widgets/type_filter_chips.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  MediaType? type;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Favorilerim')),
        body: ListenableBuilder(
          listenable: store,
          builder: (_, __) => Column(children: [
            TypeFilterChips(selected: type, onChanged: (t) => setState(() => type = t)),
            Expanded(
              child: ListView(children: [
                for (final m in mockMedia)
                  if (store.favorites.contains(m.id) && (type == null || m.type == type))
                    Dismissible(
                      key: ValueKey(m.id),
                      onDismissed: (_) => store.toggleFavorite(m.id),
                      child: MediaCard(item: m),
                    ),
              ]),
            ),
          ]),
        ),
      );
}
