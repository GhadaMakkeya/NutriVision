class AlternativeSuggestion {
  const AlternativeSuggestion({
    required this.name,
    required this.subtitle,
    required this.imageQuery,
    required this.estimatedCalories,
    this.imageUrl = '',
    this.imageAuthor = '',
    this.imageAuthorUrl = '',
    this.imageSourceUrl = '',
  });

  final String name;
  final String subtitle;
  final String imageQuery;
  final num estimatedCalories;
  final String imageUrl;
  final String imageAuthor;
  final String imageAuthorUrl;
  final String imageSourceUrl;

  factory AlternativeSuggestion.fromJson(Map<String, dynamic> json) {
    final rawCalories = json['estimated_calories'] ?? json['calories'];
    return AlternativeSuggestion(
      name: _string(json['name']),
      subtitle: _string(json['subtitle']),
      imageQuery: _string(json['image_query']),
      imageUrl: _string(json['image_url']),
      imageAuthor: _string(json['image_author']),
      imageAuthorUrl: _string(json['image_author_url']),
      imageSourceUrl: _string(json['image_source_url']),
      estimatedCalories: rawCalories is num
          ? rawCalories
          : num.tryParse(rawCalories?.toString() ?? '') ?? 0,
    );
  }
}

class HealthyAlternativesResponse {
  const HealthyAlternativesResponse({
    required this.category,
    required this.items,
    required this.mindfulTip,
  });

  final String category;
  final List<AlternativeSuggestion> items;
  final String mindfulTip;

  factory HealthyAlternativesResponse.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    return HealthyAlternativesResponse(
      category: _string(json['category']),
      items: rawItems is List
          ? rawItems
                .whereType<Map>()
                .map(
                  (item) => AlternativeSuggestion.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .where((item) => item.name.isNotEmpty)
                .toList(growable: false)
          : const [],
      mindfulTip: _string(json['mindful_tip']),
    );
  }
}

String _string(dynamic value) => value is String ? value.trim() : '';
