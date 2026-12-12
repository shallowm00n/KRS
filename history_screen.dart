
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'link_inspection_screen.dart';
import 'app_state.dart';
import 'main.dart' show AppStateScope, AppColors;

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  IconData platformIcon(String platform) {
    switch (platform) {
      case 'Instagram':
        return Icons.camera_alt_rounded;
      case 'Pinterest':
        return Icons.push_pin_rounded;
      default:
        return Icons.link_rounded;
    }
  }

  Color platformColor(String platform) {
    switch (platform) {
      case 'Instagram':
        return const Color(0xFFE65B91);
      case 'Pinterest':
        return const Color(0xFFE60023);
      default:
        return AppColors.primary;
    }
  }

  String formatDate(DateTime date) {
    final difference = DateTime.now().difference(date);

    if (difference.inMinutes < 1) {
      return 'Just now';
    }

    if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    }

    if (difference.inDays < 1) {
      return '${difference.inHours} hours ago';
    }

    if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    }

    return '${date.day}/${date.month}/${date.year}';
  }

  void deleteItem(int index) {
    AppStateScope.of(context).removeHistory(index);
  }

  void clearHistory() {
    AppStateScope.of(context).clearHistory();
  }

  void copyUrl(String url) {
    Clipboard.setData(ClipboardData(text: url));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Link copied to clipboard'),
      ),
    );
  }

  void confirmClearHistory() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Clear history?'),
          content: const Text(
            'This will permanently remove all inspected links from your history.',
            style: TextStyle(color: AppColors.secondaryText),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                clearHistory();
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Clear all',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget historyCard(HistoryItem item, int index) {
    final color = platformColor(item.platform);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  platformIcon(item.platform),
                  color: color,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.platform,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      formatDate(item.date),
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                tooltip: 'Delete entry',
                onPressed: () => deleteItem(index),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.secondaryText,
                  size: 21,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item.url,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Copy URL',
                  onPressed: () => copyUrl(item.url),
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 17,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 13),

          SizedBox(
            width: double.infinity,
            height: 43,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        LinkInspectionScreen(url: item.url),
                  ),
                );
              },
              icon: const Icon(
                Icons.open_in_new_rounded,
                size: 17,
              ),
              label: const Text(
                'Reopen inspection',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(
                  color: AppColors.primary.withValues(alpha: 0.5),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 105,
            width: 105,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.09),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: const Icon(
              Icons.history_rounded,
              color: AppColors.primary,
              size: 48,
            ),
          ),
          const SizedBox(height: 23),
          const Text(
            'Your history is empty',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Links you inspect will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final history = AppStateScope.of(context).history;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Your history.',
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                ),

                if (history.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear history',
                    onPressed: confirmClearHistory,
                    icon: const Icon(
                      Icons.delete_sweep_outlined,
                      color: AppColors.primary,
                      size: 25,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              '${history.length} inspected ${history.length == 1 ? 'link' : 'links'}',
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 25),

            // HISTORY LIST
            Expanded(
              child: history.isEmpty
                  ? emptyState()
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        return historyCard(history[index], index);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
