
import 'package:flutter/material.dart';
import 'main.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyPage(
      icon: Icons.history,
      title: 'Nothing to see yet',
      subtitle: 'Your previous media activity will appear here.',
    );
  }
}
