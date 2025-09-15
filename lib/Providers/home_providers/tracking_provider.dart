import 'dart:async';
import 'package:flutter/material.dart';
import 'package:monitor/Providers/screenshot_provider.dart';
import 'package:monitor/Providers/window_usage_provider.dart';
import 'package:monitor/activity_monitor.dart';
import 'package:monitor/services/tracking_services.dart';

enum TrackingStatus { idle, running }

class TrackingProvider extends ChangeNotifier {
  final TrackingService _service = TrackingService();
  final screenshotProvider = ScreenshotProvider();
  final windowUsageProvider = WindowUsageProvider();

  String? currentSessionId;
  String? currentSlotId;
  TrackingStatus status = TrackingStatus.idle;
  Timer? _timer;
  Duration elapsed = Duration.zero;

  DateTime? slotStartTime;

  String get elapsedText {
    final hours = elapsed.inHours.toString().padLeft(2, '0');
    final minutes = (elapsed.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  Future<void> startSession(String userId, {String? projectId}) async {
    if (status == TrackingStatus.running) return;

    status = TrackingStatus.running;

   print("func called");
    windowUsageProvider.startTrackingActiveApp();
    // start monitioring app use
   
    // new session created for user
    currentSessionId = await _service.startSession(userId);

    // Start first slot immediately
    currentSlotId = await _service.createTimeSlot(currentSessionId!);
    slotStartTime = DateTime.now().toUtc();

    // take screenshot
    screenshotProvider.captureAndUploadScreenshot(currentSlotId!);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());

    notifyListeners();
  }

  Future<void> stopSession() async {
    if (status == TrackingStatus.idle) return;

    _timer?.cancel();

    windowUsageProvider.stopTracking();

    // 
    if (currentSlotId != null && slotStartTime != null) {
      final now = DateTime.now().toUtc();
      final workedMinutes =
          now.difference(slotStartTime!).inMinutes.clamp(0, 10);

      // ✅ fetch real activity percent from ActivityMonitor
      final stats = ActivityMonitor.getActivitySlot();
      print(stats.keyboardPercent);
      print(stats.mousePercent);
      await _service.updateSlotEndTime(
        currentSlotId!,
        workedMinutes,
        stats.overallPercent, // send overall %
        // ⚡ later you can extend API to also accept stats.keyboardPercent & stats.mousePercent
      );
    }

    if (currentSessionId != null) {
      await _service.stopSession(currentSessionId!);
    }

    status = TrackingStatus.idle;
    currentSessionId = null;
    currentSlotId = null;
    slotStartTime = null;
    elapsed = Duration.zero;

    notifyListeners();
  }

  void _tick() async {
    if (status != TrackingStatus.running) return;

    elapsed += const Duration(seconds: 1);

    // every 5 min (300s)
    if (elapsed.inSeconds % 300 == 0 && currentSessionId != null) {
      if (currentSlotId != null && slotStartTime != null) {
        final now = DateTime.now().toUtc();
        final workedMinutes =
            now.difference(slotStartTime!).inMinutes.clamp(0, 10);

        // ✅ fetch real activity percent from ActivityMonitor
        final stats = ActivityMonitor.getActivitySlot();
        await _service.updateSlotEndTime(
          currentSlotId!,
          workedMinutes,
          stats.overallPercent,
        );
      }

      // take screenshot
      screenshotProvider.captureAndUploadScreenshot(currentSlotId!);

      // start new slot
      currentSlotId = await _service.createTimeSlot(currentSessionId!);
      slotStartTime = DateTime.now().toUtc();
    }

    notifyListeners();
  }
}