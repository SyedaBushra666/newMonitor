import 'dart:async';
import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:monitor/models/app_usage_record.dart';
import 'package:win32/win32.dart';

class WindowUsageProvider with ChangeNotifier {
  String? _currentApp;
  DateTime? _startTime;
  bool _isTracking = false;
  List<AppUsageRecord> _usageList = [];
  Timer? _trackingTimer;

  // Start tracking
  void startTrackingActiveApp() {
    if (_isTracking) return;
    _isTracking = true;
    debugPrint("🟢 Window tracking started");

    _checkActiveWindow();
    _trackingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _checkActiveWindow();
    });
  }

  // Check active window every second
  void _checkActiveWindow() {
    final hwnd = GetForegroundWindow();
    final buffer = wsalloc(256);
    try {
      GetWindowText(hwnd, buffer, 256);
      final title = buffer.toDartString();
      if (title.isEmpty) return;

      // Finalize current app usage before switching
      if (_currentApp != null && _startTime != null) {
        _finalizeCurrentApp();
      }

      // If switched app, reset tracking
      if (_currentApp == null || _currentApp != title) {
        _currentApp = title;
        _startTime = DateTime.now();
        debugPrint("🔄 Switched to: $title");
      }
    } finally {
      free(buffer);
    }
    notifyListeners();
  }

  // Finalize current app usage and update the list
  void _finalizeCurrentApp() {
    if (_currentApp != null && _startTime != null) {
      final endTime = DateTime.now();
      final duration = endTime.difference(_startTime!);

      final existingRecordIndex =
          _usageList.indexWhere((record) => record.appName == _currentApp);

      if (existingRecordIndex != -1) {
        final existingRecord = _usageList[existingRecordIndex];
        _usageList[existingRecordIndex] = AppUsageRecord(
          type: existingRecord.type,
          appName: existingRecord.appName,
          duration: existingRecord.duration + duration,
          sessions: existingRecord.sessions + 1,
        );
      } else {
        _usageList.add(
          AppUsageRecord(
            type: isWebsite(_currentApp!) ? "web" : "app",
            appName: _currentApp!,
            duration: duration,
            sessions: 1,
          ),
        );
      }
      _startTime = DateTime.now(); // reset for next tick
    }
  }

  // Detect if it's a website
  bool isWebsite(String title) {
    final websitePatterns = [
      'http://',
      'https://',
      'www.',
      '.com',
      '.org',
      '.net',
      '.io',
      '.dev',
      '.edu',
      '.gov',
      ' - Google Chrome',
      ' - Firefox',
      ' - Microsoft Edge',
      ' - Brave',
      ' - Safari',
      ' - Opera',
    ];
    return websitePatterns.any((pattern) => title.contains(pattern));
  }

  // Stop tracking
  void stopTracking() {
    if (!_isTracking) return;
    _trackingTimer?.cancel();
    _finalizeCurrentApp();
    _isTracking = false;

    debugPrint("🛑 Tracking Stopped. Final List:");
    for (var record in _usageList) {
      debugPrint(
        " - ${record.appName}: ${record.duration.inSeconds}s (${record.sessions} sessions)",
      );
    }
    notifyListeners();
  }

  // Called on every new slot (5 min) -> upload & clear
  List<AppUsageRecord> clearAndGetUsage() {
    _finalizeCurrentApp(); // finalize latest before clearing
    final data = List<AppUsageRecord>.from(_usageList);
    _usageList.clear();
    return data;
  }
}
