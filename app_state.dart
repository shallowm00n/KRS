
import 'package:flutter/material.dart';

class HistoryItem {
  final String url;
  final String platform;
  final DateTime date;

  HistoryItem({
    required this.url,
    required this.platform,
    required this.date,
  });
}

class DownloadItem {
  final int id;
  final String name;
  final String format;

  double progress;
  bool isPaused;
  bool isCompleted;

  DownloadItem({
    required this.id,
    required this.name,
    required this.format,
    this.progress = 0,
    this.isPaused = false,
    this.isCompleted = false,
  });
}

class AppState extends ChangeNotifier {
  final List<HistoryItem> history = [];
  final List<DownloadItem> downloads = [];

  int _nextDownloadId = 1;

  void addHistory(String url) {
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';

    String platform;

    if (host == 'instagram.com' ||
        host.endsWith('.instagram.com')) {
      platform = 'Instagram';
    } else if (host == 'pinterest.com' ||
        host.endsWith('.pinterest.com') ||
        host == 'pin.it') {
      platform = 'Pinterest';
    } else {
      platform = 'Direct Link';
    }

    history.insert(
      0,
      HistoryItem(
        url: url,
        platform: platform,
        date: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  void removeHistory(int index) {
    if (index < 0 || index >= history.length) return;

    history.removeAt(index);
    notifyListeners();
  }

  void clearHistory() {
    history.clear();
    notifyListeners();
  }

  void addDownload({
    required String name,
    required String format,
  }) {
    downloads.insert(
      0,
      DownloadItem(
        id: _nextDownloadId++,
        name: name,
        format: format,
      ),
    );

    notifyListeners();
  }

  void removeDownload(int id) {
    downloads.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearCompletedDownloads() {
    downloads.removeWhere((item) => item.isCompleted);
    notifyListeners();
  }

  void togglePause(DownloadItem item) {
    item.isPaused = !item.isPaused;
    notifyListeners();
  }

  void updateDownloadProgress(DownloadItem item, double progress) {
    item.progress = progress.clamp(0.0, 1.0);

    if (item.progress >= 1.0) {
      item.isCompleted = true;
    }

    notifyListeners();
  }
}
