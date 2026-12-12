
import 'package:flutter/material.dart';
import 'main.dart' show AppColors;

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool wifiOnly = false;

  Widget sectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 11,
          letterSpacing: 1.8,
        ),
      ),
    );
  }

  Widget settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }

  void showInfo(String title, String message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: AppColors.secondaryText,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Got it',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            const Text(
              'Settings.',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Make VidLink work your way.',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 32),

            // PREFERENCES
            sectionHeading('PREFERENCES'),

            settingsTile(
              icon: Icons.notifications_none_rounded,
              title: 'Notifications',
              subtitle: 'Receive download notifications',
              trailing: Switch(
                value: notifications,
                activeThumbColor: AppColors.primary,
                onChanged: (value) {
                  setState(() {
                    notifications = value;
                  });
                },
              ),
            ),

            settingsTile(
              icon: Icons.wifi_rounded,
              title: 'Wi-Fi only',
              subtitle: 'Restrict downloads to Wi-Fi',
              trailing: Switch(
                value: wifiOnly,
                activeThumbColor: AppColors.primary,
                onChanged: (value) {
                  setState(() {
                    wifiOnly = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 22),

            // STORAGE
            sectionHeading('STORAGE'),

            settingsTile(
              icon: Icons.folder_outlined,
              title: 'Download location',
              subtitle: 'Manage your media storage',
              trailing: IconButton(
                onPressed: () {
                  showInfo(
                    'Download location',
                    'The download folder will be configured '
                    'when actual downloading is implemented.',
                  );
                },
                icon: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.secondaryText,
                ),
              ),
            ),

            const SizedBox(height: 22),

            // ABOUT
            sectionHeading('ABOUT'),

            settingsTile(
              icon: Icons.info_outline_rounded,
              title: 'About VidLink',
              subtitle: 'Your media. Your control.',
              trailing: IconButton(
                onPressed: () {
                  showInfo(
                    'About VidLink',
                    'VidLink is a media link inspection '
                    'and download management application.\n\n'
                    'Version: 1.1.1\n'
                    'Built with Flutter.',
                  );
                },
                icon: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.secondaryText,
                ),
              ),
            ),

            settingsTile(
              icon: Icons.code_rounded,
              title: 'App version',
              subtitle: 'VidLink 1.1.1',
              trailing: const Icon(
                Icons.check_circle_outline_rounded,
                color: AppColors.success,
                size: 22,
              ),
            ),

            const SizedBox(height: 32),

            // FOOTER
            Center(
              child: Column(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Icon(
                      Icons.all_inclusive_rounded,
                      color: AppColors.primary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 13),
                  const Text(
                    'VIDLINK',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'YOUR MEDIA. YOUR CONTROL.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 9,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(height: 13),
                  Container(
                    width: 30,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
