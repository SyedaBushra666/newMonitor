import 'dart:ffi';
import 'dart:async';
import 'package:ffi/ffi.dart';
import 'package:win32/win32.dart';

class ActivityStats {
  final int keyboardPercent;
  final int mousePercent;
  final int overallPercent;

  ActivityStats(this.keyboardPercent, this.mousePercent, this.overallPercent);

  @override
  String toString() =>
      "Keyboard: $keyboardPercent%, Mouse: $mousePercent%, Overall: $overallPercent%";
}

class ActivityMonitor {
  static int _keyboardCount = 0;
  static int _mouseCount = 0;
  static int _keyboardHookId = 0;
  static int _mouseHookId = 0;

  static late final Pointer<NativeFunction<HOOKPROC>> _keyboardCallback;
  static late final Pointer<NativeFunction<HOOKPROC>> _mouseCallback;

  static Timer? _pumpTimer;

  // Keyboard callback
  static int _keyboardHookProc(int nCode, int wParam, int lParam) {
    if (nCode >= 0 &&
        (wParam == WM_KEYDOWN || wParam == WM_SYSKEYDOWN)) {
      _keyboardCount++;
      // print("Key pressed ($_keyboardCount)");
    }
    return CallNextHookEx(0, nCode, wParam, lParam);
  }

  // Mouse callback
  static int _mouseHookProc(int nCode, int wParam, int lParam) {
    if (nCode >= 0 &&
        (wParam == WM_MOUSEMOVE ||
            wParam == WM_LBUTTONDOWN ||
            wParam == WM_RBUTTONDOWN ||
            wParam == WM_MBUTTONDOWN)) {
      _mouseCount++;
      // print("Mouse event ($_mouseCount)");
    }
    return CallNextHookEx(0, nCode, wParam, lParam);
  }

  // Start monitoring
  static void startMonitoring() {
    _keyboardCallback =
        Pointer.fromFunction<HOOKPROC>(_keyboardHookProc, 0);
    _mouseCallback =
        Pointer.fromFunction<HOOKPROC>(_mouseHookProc, 0);

    _keyboardHookId =
        SetWindowsHookEx(WH_KEYBOARD_LL, _keyboardCallback, NULL, 0);
    _mouseHookId =
        SetWindowsHookEx(WH_MOUSE_LL, _mouseCallback, NULL, 0);

    _keyboardCount = 0;
    _mouseCount = 0;

    // Pump Windows messages every 50ms
    _pumpTimer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      final msg = calloc<MSG>();
      while (PeekMessage(msg, 0, 0, 0, PM_REMOVE) != 0) {
        TranslateMessage(msg);
        DispatchMessage(msg);
      }
      calloc.free(msg);
    });

    print('✅ Activity monitoring started');
  }

  // Stop monitoring
  static void stopMonitoring() {
    if (_keyboardHookId != 0) UnhookWindowsHookEx(_keyboardHookId);
    if (_mouseHookId != 0) UnhookWindowsHookEx(_mouseHookId);

    _keyboardHookId = 0;
    _mouseHookId = 0;

    _pumpTimer?.cancel();
    _pumpTimer = null;

    print('🛑 Activity monitoring stopped');
  }

  // Get activity stats for the last slot
  static ActivityStats getActivitySlot() {
    final kb = _keyboardCount;
    final ms = _mouseCount;

    // Reset counters
    _keyboardCount = 0;
    _mouseCount = 0;

    // Thresholds (adjust these)
    const kbThreshold = 20;
    const msThreshold = 20;

    final kbPercent = (kb * 100 ~/ kbThreshold).clamp(0, 100);
    final msPercent = (ms * 100 ~/ msThreshold).clamp(0, 100);

    final overall = ((kbPercent + msPercent) ~/ 2);

    return ActivityStats(kbPercent, msPercent, overall);
  }
}
