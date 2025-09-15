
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

  void startTrackingActiveApp(){
      if(_isTracking) return;
      _isTracking =true;
      print("window tracking started");
      _checkActiveWindow();
    _trackingTimer = Timer.periodic(const Duration(seconds: 1),(timer){
           _checkActiveWindow();
    });
    
  }
  void _checkActiveWindow() {
    print("start");
    final hwnd = GetForegroundWindow();
    final buffer = wsalloc(256);
    try {
      GetWindowText(hwnd, buffer, 256);
      final title = buffer.toDartString();
      debugPrint(title);
      if (title.isEmpty) return;

      if (_currentApp == null) {
        _currentApp = title;
        _startTime = DateTime.now();
  
      } else if (_currentApp != title) {
        _finalizeCurrentApp(); // Sync again now
        _currentApp = title;
        _startTime = DateTime.now();
        debugPrint("🔄 Switched to: $title");
      }
    } finally {
      free(buffer);
    }
    notifyListeners();
  }

  // CHANGED: Back to synchronous, only updates local state
  void _finalizeCurrentApp() {
    if (_currentApp != null && _startTime != null) {
      final endTime = DateTime.now();
      final duration = endTime.difference(_startTime!);
      final existingRecordIndex = _usageList.indexWhere(
           (record) => record.appName == _currentApp
      );
      // means recoed 
      if(existingRecordIndex != -1)
      {
         final existingRecord = _usageList[existingRecordIndex];
         _usageList[existingRecordIndex] =
           AppUsageRecord(type: existingRecord.type, appName: existingRecord.appName, duration: existingRecord.duration + duration, sessions: existingRecord.sessions + 1);
      } else {
        // this is for new app record 
      _usageList.add(
        AppUsageRecord(
          type: isWebsite(_currentApp!)  ? "web": "app",
           appName: _currentApp!,
            duration: duration,
             sessions: 1
        )
      );
      }

    }
  }

  bool isWebsite(String title) {
    final websitePatterns = [
      'http://', 'https://', 'www.',
      '.com', '.org', '.net', '.io', '.dev', '.edu', '.gov',
      ' - Google Chrome', ' - Firefox', ' - Microsoft Edge', 
      ' - Brave', ' - Safari', ' - Opera',
    ];
    return websitePatterns.any((pattern) => title.contains(pattern));
  }



  void stopTracking() {
    if (!_isTracking) return;
     _trackingTimer?.cancel();
    _finalizeCurrentApp(); // Sync now
    _isTracking = false;
    notifyListeners();
      debugPrint("🛑 Tracking Stopped. Final List:");
    for (var record in _usageList) {
      debugPrint(" - ${record.appName}: ${record.duration.inSeconds}s (${record.sessions} sessions)");
    }
  }

}