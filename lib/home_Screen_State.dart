import 'package:sign_up_log_in_product_detail/home_Screen_Data.dart';

enum HomeStatus { loading, success, failure }

class HomeScreenState {
  final HomeStatus status;
  final HomeScreenData? data;
  final int selectedIndex;

  const HomeScreenState({
    this.status = HomeStatus.loading,
    this.data,
    this.selectedIndex = 0,
  });

  HomeScreenState copyWith({
    HomeStatus? status,
    HomeScreenData? data,
    int? selectedIndex,
  }) {
    return HomeScreenState(
      status: status ?? this.status,
      data: data ?? this.data,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [status, data, selectedIndex];
}
