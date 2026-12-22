import 'package:flutter/material.dart';
import 'data/store.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/watchlist_screen.dart';
import 'screens/settings_screen.dart';

void main() => runApp(const FilmDolabiApp());

class FilmDolabiApp extends StatelessWidget {
  const FilmDolabiApp({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: store,
        builder: (_, __) => MaterialApp(
          title: 'FilmDolabı',
          theme: ThemeData(colorSchemeSeed: const Color(0xFF007A85)),
          darkTheme: ThemeData(
              colorSchemeSeed: const Color(0xFF007A85),
              brightness: Brightness.dark),
          themeMode: store.dark ? ThemeMode.dark : ThemeMode.light,
          home: const MainShell(),
        ),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: index, children: const [
          HomeScreen(),
          SearchScreen(),
          FavoritesScreen(),
          WatchlistScreen(),
          SettingsScreen(),
        ]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) => setState(() => index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Ana Sayfa'),
            NavigationDestination(icon: Icon(Icons.search), label: 'Arama'),
            NavigationDestination(icon: Icon(Icons.favorite), label: 'Favoriler'),
            NavigationDestination(icon: Icon(Icons.bookmark), label: 'İzleme'),
            NavigationDestination(icon: Icon(Icons.settings), label: 'Ayarlar'),
          ],
        ),
      );
}
