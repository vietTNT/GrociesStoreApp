enum AccountStatus { loading, success, failure }

enum LogoutStatus { none, showConfirmation, loggedOut }

class AccountState {
  final AccountStatus status;
  final String userName;
  final String userEmail;
  final String avatarPath;
  final LogoutStatus logoutStatus;
  final int selectedIndex;

  // Thêm các trường mới
  final bool isAccessActive;
  final bool isLoading;
  final String generalError;

  const AccountState({
    this.status = AccountStatus.loading,
    this.userName = '',
    this.userEmail = '',
    this.avatarPath = '',
    this.logoutStatus = LogoutStatus.none,
    this.selectedIndex = 4,
    this.isAccessActive = false,
    this.isLoading = false,
    this.generalError = '',
  });

  AccountState copyWith({
    AccountStatus? status,
    String? userName,
    String? userEmail,
    String? avatarPath,
    LogoutStatus? logoutStatus,
    int? selectedIndex,
    bool? isAccessActive,
    bool? isLoading,
    String? generalError,
  }) {
    return AccountState(
      status: status ?? this.status,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      avatarPath: avatarPath ?? this.avatarPath,
      logoutStatus: logoutStatus ?? this.logoutStatus,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isAccessActive: isAccessActive ?? this.isAccessActive,
      isLoading: isLoading ?? this.isLoading,
      generalError: generalError ?? this.generalError,
    );
  }

  @override
  List<Object?> get props => [
    status,
    userName,
    userEmail,
    avatarPath,
    logoutStatus,
    selectedIndex,
    isAccessActive,
    isLoading,
    generalError,
  ];
}
