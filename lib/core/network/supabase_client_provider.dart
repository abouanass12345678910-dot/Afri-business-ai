import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env_config.dart';

/// Initialise Supabase uniquement si `SUPABASE_URL` et `SUPABASE_ANON_KEY`
/// ont été fournis via `--dart-define`.
Future<void> initializeSupabaseIfConfigured() async {
  if (!EnvConfig.isSupabaseConfigured) {
    return;
  }
  await Supabase.initialize(
    url: EnvConfig.supabaseUrl,
    anonKey: EnvConfig.supabaseAnonKey,
  );
}

/// Fournit le client Supabase s'il est initialisé, sinon `null` en mode hors-ligne/init.
final Provider<SupabaseClient?> supabaseClientProvider =
    Provider<SupabaseClient?>((ref) {
  if (!EnvConfig.isSupabaseConfigured) {
    return null;
  }
  return Supabase.instance.client;
});
