import 'package:monitor/models/app_usage_record.dart';
import 'package:monitor/services/supabase_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TrackingService {
  final supabase = Supabase.instance.client;


  // round to 10 mins
  
Future<void> updateSlotEndTime(
  String slotId,
  int workedMinutes,
  int activityPercent,
) async {
  await supabase.from("time_slots").update({
    'worked_minutes': workedMinutes.clamp(0, 10),
    'activity_percent': activityPercent.clamp(0, 100),
    'end_time': DateTime.now().toUtc().toIso8601String(), // ✅ add this
  }).eq('id', slotId);
}
  DateTime roundTo10Min(DateTime time) {
    final minutes = (time.minute ~/ 10) * 10; // floor to 10s
    return DateTime(
      time.year,
      time.month,
      time.day,
      time.hour,
      minutes,
    );
  }

  

  /// Start a new session
  Future<String?> startSession(String userId, {String? projectId}) async {
    final response = await supabase.from('sessions').insert({
      'user_id': userId,
      'project_id': projectId,
      'start_time': DateTime.now().toIso8601String(),
    }).select();
    return response.isNotEmpty ? response[0]['id'] : null;
  }

  

  // we will update end_time and status of user
  Future<void> stopSession(String sessionId) async {
    print("stop session ");
    final now = DateTime.now();
    await supabase
        .from("sessions")
        .update({'end_time': now.toIso8601String(), 'status': "stopped"}).eq(
            'id', sessionId);
  }

    /// Inserts screenshot into `screenshots` table (many per slot)
Future<void> insertAppUsageRecord({
  required String slotId,
  required List<AppUsageRecord> usageList,
}) async {
  try {
    // Convert usageList -> JSON list
    final data = usageList.map((r) => {
          'app_name': r.appName,
          'type': r.type,
          'duration_seconds': r.duration.inSeconds,
          'sessions': r.sessions,
        }).toList();

    await SupabaseService.client.from('app_usage').insert({
      'slot_id': slotId,
      'usage_list': data, // ✅ send mapped list
    });
  } catch (e) {
    throw Exception('Insert failed: $e');
  }
}

  Future<String> createTimeSlot(
    String sessionId,
  ) async {
    final now = DateTime.now().toUtc();
    final startTime = roundTo10Min(now);
    final endTime = startTime.add(const Duration(minutes: 5));
    print("Hiiiiiiiiiiiiiiiii");
    print(startTime);
    final response = await supabase.from("time_slots").insert({
      'session_id': sessionId,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
      'worked_minutes': 0,
      'activity_percent': 0
    }).select();
    return response.isNotEmpty ? response[0]['id'] : null;
  }
}
