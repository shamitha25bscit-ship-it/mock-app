import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class IntrovaApp extends StatefulWidget {
  const IntrovaApp({super.key, this.showSplash = true});

  final bool showSplash;

  @override
  State<IntrovaApp> createState() => _IntrovaAppState();
}

class _IntrovaAppState extends State<IntrovaApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  late bool _showSplash;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;
  }

  void _completeSplash() {
    if (!mounted || !_showSplash) return;
    setState(() => _showSplash = false);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onExplore: () => setState(() => _selectedIndex = 1)),
      const ExploreScreen(),
      const ProfileScreen(),
    ];

    final mainShell = Scaffold(
      key: const ValueKey('main-shell'),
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
        duration: const Duration(milliseconds: 450),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash-screen'),
                onFinished: _completeSplash,
              )
            : mainShell,
      ),
    );
  }
}
