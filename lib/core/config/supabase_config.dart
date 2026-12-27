/// Configuration Supabase injectée au moment de la compilation.
/// Ne jamais mettre de clé secrète/service_role dans une application mobile.
abstract final class SupabaseConfig {
  static const url = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey =
      String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  static bool get isConfigured {
    final uri = Uri.tryParse(url);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        publishableKey.startsWith('sb_publishable_');
  }
}
