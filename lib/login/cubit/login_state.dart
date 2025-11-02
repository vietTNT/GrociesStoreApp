enum LoginStatus { initial, loading, success, failure }

class LoginState {
  final LoginStatus status;

  final bool showPassword;
  final bool isButtonEnabled;
  final bool isLoading;
  final bool isLoginSuccess;

  final String email;
  final String password;

  final String? emailError;
  final String? passwordError;
  final String generalError;

  final String promptText;
  final String signUpText;

  const LoginState({
    this.status = LoginStatus.initial,
    this.showPassword = false,
    this.isButtonEnabled = false,
    this.isLoading = false,
    this.isLoginSuccess = false,
    this.email = '',
    this.password = '',
    this.emailError,
    this.passwordError,
    this.generalError = '',
    this.promptText = "Don't have an account?",
    this.signUpText = " Sign up",
  });

  LoginState copyWith({
    LoginStatus? status,
    bool? showPassword,
    bool? isButtonEnabled,
    bool? isLoading,
    bool? isLoginSuccess,
    String? email,
    String? password,
    String? emailError,
    bool clearEmailError = false,
    String? passwordError,
    bool clearPasswordError = false,
    String? generalError,
    String? promptText,
    String? signUpText,
  }) {
    return LoginState(
      status: status ?? this.status,
      showPassword: showPassword ?? this.showPassword,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      isLoading: isLoading ?? this.isLoading,
      isLoginSuccess: isLoginSuccess ?? this.isLoginSuccess,
      email: email ?? this.email,
      password: password ?? this.password,
      emailError: clearEmailError ? null : emailError ?? this.emailError,
      passwordError: clearPasswordError
          ? null
          : passwordError ?? this.passwordError,
      generalError: generalError ?? this.generalError,
      promptText: promptText ?? this.promptText,
      signUpText: signUpText ?? this.signUpText,
    );
  }

  @override
  List<Object?> get props => [
    status,
    showPassword,
    isButtonEnabled,
    isLoading,
    isLoginSuccess,
    email,
    password,
    emailError,
    passwordError,
    generalError,
    promptText,
    signUpText,
  ];
}
