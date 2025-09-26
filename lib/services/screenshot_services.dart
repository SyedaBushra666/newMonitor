import 'dart:typed_data';
import 'package:monitor/models/app_usage_record.dart';
import 'package:monitor/services/supabase_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class ScreenshotService {
  /// Uploads screenshot to Supabase Storage and returns the public URL
  Future<String> uploadScreenshot(Uint8List bytes) async {
    final fileName = '${const Uuid().v4()}.png';
    final filePath = 'screenshots/$fileName';

    try {
      await SupabaseService.client.storage
          .from('snaps')
          .uploadBinary(
            filePath,
            bytes,
            fileOptions: const FileOptions(contentType: 'image/png'),
          );

      // Public URL (if bucket is private, generate signed URL instead)
      return SupabaseService.client.storage
          .from('snaps')
          .getPublicUrl(filePath);
    } catch (e) {
      throw Exception('Upload failed: $e');
    }
  }

  /// Inserts screenshot into `screenshots` table (many per slot)
  Future<void> insertScreenshot({
    required String slotId,
    required String screenshotUrl,
  }) async {
    try {
      await SupabaseService.client.from('screenshots').insert({
        'slot_id': slotId,
        'image_url': screenshotUrl,
        'taken_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Insert failed: $e');
    }
  }

}



