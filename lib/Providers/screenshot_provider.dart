import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:monitor/features/functions/screen_capture_code.dart';
import 'package:monitor/services/screenshot_services.dart';

class ScreenshotProvider with ChangeNotifier {


  bool _isCapturing = false;


  final ScreenshotService _screenshotService = ScreenshotService();

  // Getters

 
  bool get isCapturing => _isCapturing;

  /// Capture a screenshot, upload to Supabase, and update the time slot record
  Future<void> captureAndUploadScreenshot(String slotId) async {
  _isCapturing = true;
  notifyListeners();

  try {
    final bytes = await captureScreenshotToMemory();
    if (bytes != null) {
    

      // Upload image to Supabase storage
      final screenshotUrl = await _screenshotService.uploadScreenshot(bytes);

      // Insert screenshot into `screenshots` table
      await _screenshotService.insertScreenshot(
        slotId: slotId,
        screenshotUrl: screenshotUrl,
      );
    }
  } catch (e) {
    debugPrint("Screenshot capture/upload failed: $e");
  } finally {
    _isCapturing = false;
    notifyListeners();
  }
}


  

  
}
