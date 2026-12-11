
import 'package:flutter/material.dart';
import 'main.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyPage(
      icon: Icons.download_for_offline_outlined,
      title: 'No downloads yet',
      subtitle: 'Your download activity will appear here.',
    );
  }
}
