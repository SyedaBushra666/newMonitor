// import 'dart:async';

// import 'package:monitor/services/activity_services.dart';

// class SlotCollector {
//   final ActivityService service;
//   final int sampleSeconds;
//   Timer? _timer;
//   final List<bool> _k = [], _m = [];

//   SlotCollector(this.service, {this.sampleSeconds = 10});

//   void start() {
//     service.start();
//     _timer = Timer.periodic(Duration(seconds: sampleSeconds), (_) {
//       final c = service.check();
//       _k.add((c["keyboard"] ?? 0) > 0);
//       _m.add((c["mouse"] ?? 0) > 0);
//     });
//   }

//   void stop() {
//     _timer?.cancel();
//     service.stop();
//   }

//   Map<String, int> percentages() {
//     final total = _k.length;
//     if (total == 0) return {"keyboard": 0, "mouse": 0, "total": 0};
//     final kAct = _k.where((e) => e).length;
//     final mAct = _m.where((e) => e).length;
//     int union = 0;
//     for (var i = 0; i < total; i++) {
//       if (_k[i] || _m[i]) union++;
//     }
//     return {
//       "keyboard": ((kAct / total) * 100).round(),
//       "mouse":    ((mAct / total) * 100).round(),
//       "total":    ((union / total) * 100).round(),
//     };
//   }

//   void reset() { _k.clear(); _m.clear(); }
// }
