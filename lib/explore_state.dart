import 'package:sign_up_log_in_product_detail/food.dart';

enum ExploreStatus { loading, success, failure }

class ExploreState {
  final ExploreStatus status;
  final List<Food> categories;
  final int selectedIndex;

  const ExploreState({
    this.status = ExploreStatus.loading,
    this.categories = const [],
    this.selectedIndex = 1,
  });

  ExploreState copyWith({
    ExploreStatus? status,
    List<Food>? categories,
    int? selectedIndex,
  }) {
    return ExploreState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [status, categories, selectedIndex];
}
