import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import 'package:movies/providers.dart';
import 'package:movies/router/app_routes.dart';

@RoutePage()
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return AutoTabsScaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBarBuilder: (context, tabsRouter) {
        return AppBar(
          title: Text(_getTitle(tabsRouter.activeIndex)),
          actions: [
            IconButton(
              tooltip: isDarkMode ? 'Tema claro' : 'Tema escuro',
              icon: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
              onPressed: () {
                ref.read(themeModeProvider.notifier).toggleTheme();
              },
            ),
          ],
        );
      },
      routes: const [
        HomeRoute(),
        GenreRoute(),
        FavoriteRoute(),
      ],
      bottomNavigationBuilder: (_, tabsRouter) => buildBottomBar(tabsRouter),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Movies';
      case 1:
        return 'Genres';
      case 2:
        return 'Favorites';
      default:
        return 'Movies';
    }
  }

  Widget buildBottomBar(TabsRouter tabsRouter) {
    return NavigationBar(
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Symbols.genres), label: 'Genre'),
        NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
      ],
      selectedIndex: tabsRouter.activeIndex,
      onDestinationSelected: (navIndex) {
        setState(() {
          tabsRouter.setActiveIndex(navIndex);
        });
      },
    );
  }
}