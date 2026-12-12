
import 'dart:async';
import 'package:flutter/material.dart';
import 'app_state.dart';
import 'main.dart' show AppStateScope, AppColors;

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});

  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  Timer? _timer;

  void addDemoDownload() {
    AppStateScope.of(context).addDownload(
      name: 'VidLink Sample Video',
      format: 'MP4 • 1080p',
    );

    startTimer();
  }

  void startTimer() {
    if (_timer?.isActive ?? false) return;

    _timer = Timer.periodic(
      const Duration(milliseconds: 300),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        final appState = AppStateScope.of(context);
        final downloads = List<DownloadItem>.from(appState.downloads);

        for (final item in downloads) {
          if (!item.isPaused && !item.isCompleted) {
            final nextProgress =
                (item.progress + 0.01).clamp(0.0, 1.0);

            appState.updateDownloadProgress(item, nextProgress);
          }
        }

        if (appState.downloads.every((item) => item.isCompleted)) {
          timer.cancel();
        }
      },
    );
  }

  void togglePause(DownloadItem item) {
    AppStateScope.of(context).togglePause(item);

    if (!item.isPaused && !item.isCompleted) {
      startTimer();
    }
  }

  void cancelDownload(DownloadItem item) {
    AppStateScope.of(context).removeDownload(item.id);

    final downloads = AppStateScope.of(context).downloads;

    if (downloads.isEmpty ||
        downloads.every((item) => item.isCompleted)) {
      _timer?.cancel();
    }
  }

  void clearCompleted() {
    AppStateScope.of(context).clearCompletedDownloads();

    final downloads = AppStateScope.of(context).downloads;

    if (downloads.isEmpty ||
        downloads.every((item) => item.isCompleted)) {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget downloadCard(DownloadItem item) {
    final percentage = (item.progress * 100).toInt();

    final statusColor = item.isCompleted
        ? AppColors.success
        : item.isPaused
            ? Colors.orangeAccent
            : AppColors.primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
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
                height: 49,
                width: 49,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.video_file_rounded,
                  color: AppColors.primary,
                  size: 27,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.format,
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                tooltip: 'Cancel download',
                onPressed: () => cancelDownload(item),
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    item.isCompleted
                        ? Icons.check_circle_rounded
                        : item.isPaused
                            ? Icons.pause_circle_filled_rounded
                            : Icons.downloading_rounded,
                    color: statusColor,
                    size: 16,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    item.isCompleted
                        ? 'Completed'
                        : item.isPaused
                            ? 'Paused'
                            : 'Downloading...',
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              Text(
                '$percentage%',
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: item.progress,
              minHeight: 7,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              color: statusColor,
            ),
          ),

          if (!item.isCompleted) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => togglePause(item),
                icon: Icon(
                  item.isPaused
                      ? Icons.play_arrow_rounded
                      : Icons.pause_rounded,
                  size: 19,
                ),
                label: Text(
                  item.isPaused ? 'Resume' : 'Pause',
                ),
              ),
            ),
          ],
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
              Icons.downloading_rounded,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Nothing downloading',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Your download queue is currently empty.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Your media will appear here.',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final downloads = appState.downloads;

    final completedCount =
        downloads.where((item) => item.isCompleted).length;

    final activeCount = downloads.length - completedCount;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            const Text(
              'Your downloads.',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Manage and track your media.',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 24),

            // DOWNLOAD STATISTICS
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
              child: Row(
                children: [
                  _statItem(
                    'TOTAL',
                    downloads.length.toString(),
                    Icons.folder_outlined,
                  ),
                  _statDivider(),
                  _statItem(
                    'ACTIVE',
                    activeCount.toString(),
                    Icons.downloading_rounded,
                  ),
                  _statDivider(),
                  _statItem(
                    'COMPLETED',
                    completedCount.toString(),
                    Icons.check_circle_outline_rounded,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 29),

            // QUEUE HEADER
            Row(
              children: [
                const Text(
                  'Download queue',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (completedCount > 0)
                  TextButton(
                    onPressed: clearCompleted,
                    child: const Text(
                      'Clear completed',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            // DOWNLOAD LIST
            Expanded(
              child: downloads.isEmpty
                  ? emptyState()
                  : ListView.builder(
                      itemCount: downloads.length,
                      itemBuilder: (context, index) {
                        return downloadCard(downloads[index]);
                      },
                    ),
            ),

            const SizedBox(height: 12),

            // DEMO BUTTON
            SizedBox(
              width: double.infinity,
              height: 53,
              child: ElevatedButton.icon(
                onPressed: addDemoDownload,
                icon: const Icon(Icons.add_rounded),
                label: const Text(
                  'Add demo download',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 19,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: AppColors.secondaryText,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statDivider() {
    return Container(
      height: 42,
      width: 1,
      color: Colors.white.withValues(alpha: 0.08),
    );
  }
}
