
import 'package:flutter/material.dart';
import 'main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool wifiOnly = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Customize your VidLink experience.',
            style: TextStyle(color: Colors.grey.shade400),
          ),

          const SizedBox(height: 30),

          const Text(
            'PREFERENCES',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          SwitchListTile(
            value: notifications,
            onChanged: (value) {
              setState(() {
                notifications = value;
              });
            },
            activeThumbColor: AppColors.primary,
            title: const Text('Notifications'),
            subtitle: const Text('Download notifications'),
          ),

          SwitchListTile(
            value: wifiOnly,
            onChanged: (value) {
              setState(() {
                wifiOnly = value;
              });
            },
            activeThumbColor: AppColors.primary,
            title: const Text('Wi-Fi only'),
            subtitle: const Text('Prefer Wi-Fi for downloads'),
          ),

          const SizedBox(height: 25),

          const Text(
            'ABOUT',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Application'),
            subtitle: Text('VidLink version 1.0.0'),
          ),

          const ListTile(
            leading: Icon(Icons.code),
            title: Text('Built with Flutter'),
            subtitle: Text('Made for learning and exploration'),
          ),
        ],
      ),
    );
  }
}
