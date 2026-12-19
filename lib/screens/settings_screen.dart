import 'package:flutter/material.dart';
import '../app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  void _soon() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming soon')),
    );
  }

  void _toggleTheme() {
    themeNotifier.value = themeNotifier.value == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    setState(() {});
  }

  void _about() {
    showAboutDialog(
      context: context,
      applicationName: 'Student Management System',
      applicationVersion: '1.0.0',
      children: const [Text('Flutter mobile app + Laravel REST API')],
    );
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 16, 0, 8),
        child: Text(text,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: kPrimary)),
      );

  Widget _group(List<Widget> children) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 1.5,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _tile(IconData icon, String label,
      {String? value, required VoidCallback onTap}) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: kPrimary),
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(value, style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
        ],
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = themeNotifier.value == ThemeMode.dark;
    return CurvedPage(
      title: 'Settings',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 38,
                backgroundColor: kPrimary.withValues(alpha: 0.15),
                child: const Text('N',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: kPrimary)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Navet Sereyvathana',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('ST007',
                        style: TextStyle(color: cs.onSurfaceVariant)),
                    Text('Information Technology',
                        style: TextStyle(color: cs.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          _title('Account'),
          _group([
            _tile(Icons.lock, 'Change Password', onTap: _soon),
            _tile(Icons.notifications, 'Notification Settings', onTap: _soon),
            _tile(Icons.language, 'Language', value: 'English', onTap: _soon),
            _tile(isDark ? Icons.dark_mode : Icons.light_mode, 'Theme Mode',
                value: isDark ? 'Dark' : 'Light', onTap: _toggleTheme),
          ]),
          _title('About'),
          _group([
            _tile(Icons.info, 'About App', onTap: _about),
            _tile(Icons.verified_user, 'Privacy Policy', onTap: _soon),
            _tile(Icons.description, 'Terms & Conditions', onTap: _soon),
          ]),
          const SizedBox(height: 16),
          Material(
            color: cs.primaryContainer.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: _soon,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Log Out',
                        style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}