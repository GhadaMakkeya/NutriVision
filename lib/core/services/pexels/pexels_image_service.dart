import 'package:dio/dio.dart';
import 'package:nutrivision/core/config/app_config.dart';

/// Fetches and caches meal photo URLs from the Pexels API by search query.
class PexelsImageService {
  PexelsImageService({Dio? dio, String? apiKey})
      : _apiKey = apiKey ?? pexelsApiKey,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://api.pexels.com/v1',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  final Dio _dio;
  final String _apiKey;
  final Map<String, String?> _cache = {};

  Future<String?> fetchImageUrl(String query) async {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty || _apiKey.trim().isEmpty) {
      return null;
    }

    if (_cache.containsKey(normalized)) {
      return _cache[normalized];
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/search',
        queryParameters: {
          'query': query.trim(),
          'per_page': 1,
        },
        options: Options(
          headers: {
            'Authorization': _apiKey.trim(),
          },
        ),
      );

      final photos = response.data?['photos'];
      String? url;
      if (photos is List && photos.isNotEmpty) {
        final first = photos.first;
        if (first is Map) {
          final src = first['src'];
          if (src is Map) {
            final medium = src['medium']?.toString().trim();
            if (medium != null && medium.isNotEmpty) {
              url = medium;
            }
          }
        }
      }

      _cache[normalized] = url;
      return url;
    } catch (_) {
      return null;
    }
  }
}
