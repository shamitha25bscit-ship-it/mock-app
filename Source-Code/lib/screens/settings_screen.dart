import 'package:material_ui/material_ui.dart';

import '../service/auth_service.dart';
import '../service/theme_controller.dart';
import '../widgets/daily_reminder_card.dart';
import '../widgets/section_header.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, this.onLogout});

  final VoidCallback? onLogout;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ThemeController _themeController = ThemeController.instance;

  @override
  void initState() {
    super.initState();
    _themeController.ensureLoaded();
  }

  void _showPrivacyPolicy() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'Introva respects your privacy.\n\n'
            '• Your self-introduction drafts, bookmarks, learning progress, '
            'and reminder preferences are stored locally on your device by '
            'default.\n'
            '• When Firebase Cloud Firestore and Authentication are connected '
            'by your project, profile and progress data sync securely under '
            'your account.\n'
            '• Voice practice recordings stay on your device unless you choose '
            'to share them.\n'
            '• We do not sell your personal data to third parties.',
            style: TextStyle(height: 1.45),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showHelpAndSupport() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Help & Support'),
        content: const SingleChildScrollView(
          child: Text(
            'Need help with Introva?\n\n'
            '• Practice & Record: Open the Practice tab to draft your intro '
            'and record audio playback.\n'
            '• Saved Topics: Bookmark any topic inside Important Topics to find '
            'it quickly in Saved.\n'
            '• Daily Reminders: Enable notifications above and pick your '
            'preferred practice time.\n\n'
            'Support Email: support@introva.app',
            style: TextStyle(height: 1.45),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout() async {
    await AuthService.instance.signOut();
    if (!mounted) return;
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
    widget.onLogout?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: _themeController,
        builder: (context, _) {
          final mode = _themeController.themeMode;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              const SectionHeader(
                title: 'Appearance',
                subtitle: 'Choose between light mode, dark mode, or system',
              ),
              const SizedBox(height: 10),
              Card(
                color: colors.surfaceContainerLow,
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: Icon(
                        mode == ThemeMode.dark
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        color: colors.primary,
                      ),
                      title: const Text('Dark Mode'),
                      subtitle: Text(
                        mode == ThemeMode.dark
                            ? 'Dark theme enabled'
                            : 'Light theme enabled',
                      ),
                      value: mode == ThemeMode.dark,
                      onChanged: (isDark) => _themeController.setThemeMode(
                        isDark ? ThemeMode.dark : ThemeMode.light,
                      ),
                    ),
                    Divider(height: 1, color: colors.outlineVariant),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_outlined),
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_outlined),
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            icon: Icon(Icons.settings_brightness_outlined),
                            label: Text('System'),
                          ),
                        ],
                        selected: {mode},
                        onSelectionChanged: (selection) =>
                            _themeController.setThemeMode(selection.first),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'Notifications',
                subtitle: 'Manage daily intro practice & topic reminders',
              ),
              const SizedBox(height: 10),
              const DailyReminderCard(),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'About & Support',
                subtitle: 'Policies and assistance',
              ),
              const SizedBox(height: 10),
              Card(
                color: colors.surfaceContainerLow,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.privacy_tip_outlined,
                        color: colors.primary,
                      ),
                      title: const Text('Privacy Policy'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _showPrivacyPolicy,
                    ),
                    Divider(height: 1, color: colors.outlineVariant),
                    ListTile(
                      leading: Icon(
                        Icons.help_outline_rounded,
                        color: colors.primary,
                      ),
                      title: const Text('Help & Support'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: _showHelpAndSupport,
                    ),
                  ],
                ),
              ),
              if (widget.onLogout != null) ...[
                const SizedBox(height: 24),
                SizedBox(
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: _confirmLogout,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: colors.error),
                      foregroundColor: colors.error,
                    ),
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text(
                      'Log Out',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
