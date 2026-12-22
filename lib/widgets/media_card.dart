import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../screens/detail_screen.dart';

void openDetail(BuildContext context, MediaItem item) => Navigator.push(
    context, MaterialPageRoute(builder: (_) => DetailScreen(item: item)));

class MediaCard extends StatelessWidget {
  final MediaItem item;
  final Widget? trailing;
  const MediaCard({super.key, required this.item, this.trailing});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: const Icon(Icons.movie),
          title: Text(item.title),
          subtitle: Text('${item.type.label} • ${item.year} • ★ ${item.rating}'),
          trailing: trailing,
          onTap: () => openDetail(context, item),
        ),
      );
}
