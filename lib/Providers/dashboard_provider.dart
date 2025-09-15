import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


class DashboardProvider extends ChangeNotifier {
  bool _sessionRunning = false;
  Duration _totalElapsed = Duration.zero;
  Duration _activeTime = Duration.zero;

  late final Ticker _ticker;

  DashboardProvider(TickerProvider tickerProvider) {
    _ticker = tickerProvider.createTicker(_onTick);
  }

  // Expose sessionRunning to UI
  bool get sessionRunning => _sessionRunning;

  // Expose formatted timer to UI
  String get formattedActiveTime {
    final hours = _activeTime.inHours.toString().padLeft(2, '0');
    final minutes = (_activeTime.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (_activeTime.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  Duration get activeTime => _activeTime;

  void toggleSession() {
    if (_sessionRunning) {
      _ticker.stop();
      _totalElapsed = _activeTime;
    } else {
      _ticker.start();
    }
    _sessionRunning = !_sessionRunning;
    notifyListeners();
  }

  void _onTick(Duration elapsed) {
    _activeTime = _totalElapsed + elapsed;
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}


