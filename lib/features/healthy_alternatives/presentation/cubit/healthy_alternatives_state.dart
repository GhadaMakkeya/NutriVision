import 'package:equatable/equatable.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';

class HealthyAlternativesState extends Equatable {
  const HealthyAlternativesState({
    this.category = 'snacks',
    this.query = '',
    this.response,
    this.errorMessage,
    this.isLoading = true,
  });

  final String category;
  final String query;
  final HealthyAlternativesResponse? response;
  final String? errorMessage;
  final bool isLoading;

  HealthyAlternativesState copyWith({
    String? category,
    String? query,
    HealthyAlternativesResponse? response,
    String? errorMessage,
    bool? isLoading,
    bool clearResponse = false,
    bool clearErrorMessage = false,
  }) {
    return HealthyAlternativesState(
      category: category ?? this.category,
      query: query ?? this.query,
      response: clearResponse ? null : response ?? this.response,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
    category,
    query,
    response,
    errorMessage,
    isLoading,
  ];
}
