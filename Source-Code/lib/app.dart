import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class IntrovaApp extends StatefulWidget {
  const IntrovaApp({super.key});

  @override
  State<IntrovaApp> createState() => _IntrovaAppState();
}

class _IntrovaAppState extends State<IntrovaApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        onProfile: () => setState(() => _selectedIndex = 2),
      ),
      const ExploreScreen(),
      const ProfileScreen(),
    ];

    final shell = Scaffold(
      key: const ValueKey('introva_shell'),
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );

    return MaterialApp(
      title: 'Introva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('introva_splash'),
                onFinished: () => setState(() => _showSplash = false),
              )
            : shell,
      ),
    );
  }
}
