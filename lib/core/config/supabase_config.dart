/// Configuration Supabase injectée au moment de la compilation.
/// Utiliser uniquement une clé publishable/anon publique, jamais service_role.
abstract final class SupabaseConfig {
  static const url = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey =
      String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  static bool get isConfigured {
    final uri = Uri.tryParse(url);
    final isPublicKey = publishableKey.startsWith('sb_publishable_') ||
        publishableKey.startsWith('eyJ');
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        isPublicKey;
  }
}
