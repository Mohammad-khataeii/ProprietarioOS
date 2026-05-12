enum BackendMode { mock, supabase }

class AppConfig {
  const AppConfig({
    required this.backendMode,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.flavor,
  });

  factory AppConfig.fromEnvironment() {
    final backendModeValue = const String.fromEnvironment(
      'CASAADMIN_BACKEND_MODE',
      defaultValue: 'mock',
    );

    return AppConfig(
      backendMode: switch (backendModeValue) {
        'supabase' => BackendMode.supabase,
        _ => BackendMode.mock,
      },
      supabaseUrl: const String.fromEnvironment('SUPABASE_URL'),
      supabaseAnonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
      flavor: const String.fromEnvironment(
        'CASAADMIN_FLAVOR',
        defaultValue: 'dev',
      ),
    );
  }

  final BackendMode backendMode;
  final String supabaseUrl;
  final String supabaseAnonKey;
  final String flavor;

  bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
