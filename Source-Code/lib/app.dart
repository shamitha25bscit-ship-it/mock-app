import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'service/firestore_service.dart';
import 'service/theme_controller.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, login, register, home }

class IntrovaApp extends StatefulWidget {
  const IntrovaApp({super.key});

  @override
  State<IntrovaApp> createState() => _IntrovaAppState();
}

class _IntrovaAppState extends State<IntrovaApp> {
  final ThemeController _themeController = ThemeController.instance;
  _AppStage _stage = _AppStage.splash;
  int _selectedIndex = 0;
  String _userName = 'Introva Learner';
  String _userEmail = 'learner@introva.app';

  @override
  void initState() {
    super.initState();
    _themeController.ensureLoaded();
  }

  String _nameFromEmail(String email) {
    final local = email.split('@').first.trim();
    if (local.isEmpty) return 'Introva Learner';
    final cleaned = local.replaceAll(RegExp(r'[._-]+'), ' ');
    return cleaned
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        onProfile: () => setState(() => _selectedIndex = 3),
      ),
      const ExploreScreen(),
      const PracticeScreen(),
      ProfileScreen(
        userName: _userName,
        userEmail: _userEmail,
        onLogout: () => setState(() {
          _selectedIndex = 0;
          _stage = _AppStage.login;
        }),
      ),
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
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Practice',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );

    final Widget currentScreen = switch (_stage) {
      _AppStage.splash => SplashScreen(
          key: const ValueKey('introva_splash'),
          onFinished: () => setState(() => _stage = _AppStage.login),
        ),
      _AppStage.login => LoginScreen(
          key: const ValueKey('introva_login'),
          onLoginSuccess: (email) => setState(() {
            _userEmail = email;
            _userName = _nameFromEmail(email);
            FirestoreService.instance.setActiveUser(
              name: _userName,
              email: _userEmail,
            );
            _selectedIndex = 0;
            _stage = _AppStage.home;
          }),
          onCreateAccount: () => setState(() => _stage = _AppStage.register),
        ),
      _AppStage.register => RegisterScreen(
          key: const ValueKey('introva_register'),
          onRegisterSuccess: (name, email) => setState(() {
            _userName = name;
            _userEmail = email;
            FirestoreService.instance.setActiveUser(
              name: _userName,
              email: _userEmail,
            );
            _selectedIndex = 0;
            _stage = _AppStage.home;
          }),
          onBackToLogin: () => setState(() => _stage = _AppStage.login),
        ),
      _AppStage.home => shell,
    };

    return ListenableBuilder(
      listenable: _themeController,
      builder: (context, _) => MaterialApp(
        title: 'Introva',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeController.themeMode,
        home: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: currentScreen,
        ),
      ),
    );
  }
}
