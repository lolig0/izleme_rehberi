import 'package:flutter/material.dart';
import '../data/store.dart';
import '../models/media_item.dart';

class DetailScreen extends StatelessWidget {
  final MediaItem item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('İçerik Detayı')),
        body: ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final fav = store.favorites.contains(item.id);
            final status = store.entries[item.id]?.status;
            return ListView(padding: const EdgeInsets.all(16), children: [
              const Icon(Icons.movie, size: 140),
              Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
              Text('${item.type.label} • ${item.category} • ${item.year} • ★ ${item.rating}'),
              const SizedBox(height: 12),
              Text(item.overview),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => store.toggleFavorite(item.id),
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                label: Text(fav ? 'Favoriden çıkar' : 'Favori'),
              ),
              Wrap(spacing: 8, children: [
                for (final s in WatchStatus.values)
                  ChoiceChip(
                    label: Text(s.label),
                    selected: status == s,
                    onSelected: (_) => store.setStatus(item.id, s),
                  ),
              ]),
            ]);
          },
        ),
      );
}
