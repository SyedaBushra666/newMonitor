import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // A single Supabase client instance for the whole app
  static final SupabaseClient client = Supabase.instance.client;
}

