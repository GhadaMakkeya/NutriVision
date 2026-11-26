class MealApiConfig {
  const MealApiConfig._();

  static const String baseUrl = 'https://nutrivision-api.aya127997.workers.dev';
  static const String analyzePath = '/analyze-meal';
  static const String appKey = 'nv-2026-xk9Qp7Lm3Zr'; // shared secret, I will fill it later

  static const String imageField = 'image';
  static const String descriptionField = 'description';
  static const String appKeyHeader = 'X-App-Key';
}
