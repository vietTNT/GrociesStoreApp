import 'package:dio/dio.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/login/data/login_request.dart';
import 'package:sign_up_log_in_product_detail/login/data/login_response.dart';
import 'package:sign_up_log_in_product_detail/storage/storage.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  // --- Kiểm tra  email ---
  bool _isEmailValid(String email) {
    final RegExp regex = RegExp(
      r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    );
    return regex.hasMatch(email);
  }

  // --- Kiểm tra mật khẩu ---
  bool _isPasswordValid(String password) {
    //  Mật khẩu phải có:
    // - Ít nhất 6 ký tự
    // - Ít nhất 1 chữ thường
    // - Ít nhất 1 chữ hoa
    // - Ít nhất 1 số
    final RegExp regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{6,}$',
    );
    return regex.hasMatch(password);
  }

  // --- Validate các trường ---
  void validateFields({required String email, required String password}) {
    String? emailError;
    String? passwordError;

    // Kiểm tra email
    if (email.isNotEmpty && !_isEmailValid(email)) {
      emailError = 'Email không đúng định dạng';
    } else {
      emailError = null;
    }

    // Kiểm tra password
    if (password.isNotEmpty && !_isPasswordValid(password)) {
      passwordError =
          'Mật khẩu phải có ít nhất 6 ký tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số';
    } else {
      passwordError = null;
    }

    final bool isButtonEnabled =
        email.isNotEmpty &&
        password.isNotEmpty &&
        emailError == null &&
        passwordError == null;

    emit(
      state.copyWith(
        email: email,
        password: password,
        emailError: emailError,
        passwordError: passwordError,
        clearEmailError: emailError == null,
        clearPasswordError: passwordError == null,
        isButtonEnabled: isButtonEnabled,
        generalError: '',
      ),
    );
  }

  // --- Hiện/ẩn mật khẩu ---
  void togglePasswordVisibility() {
    emit(state.copyWith(showPassword: !state.showPassword));
  }

  void clearError() {
    emit(state.copyWith(generalError: ''));
  }

  void clearSuccessState() {
    emit(state.copyWith(isLoginSuccess: false));
  }

  void handleSignUpResult(String? result) {
    if (result != null && result.isNotEmpty) {
      emit(state.copyWith(promptText: result, signUpText: ""));
    }
  }

  Future<void> performLogin() async {
    if (!state.isButtonEnabled) return;

    print(' Gửi yêu cầu đăng nhập...');
    print('Email nhập: ${state.email}');
    print('Password nhập: ${state.password}');

    emit(
      state.copyWith(isLoading: true, isLoginSuccess: false, generalError: ''),
    );

    Dio dio = Dio();

    try {
      final Response response = await dio.post(
        "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/auth-service/login",
        data: LoginRequest(
          email: state.email,
          password: state.password,
        ).toJson(),
      );

      print(' Phản hồi từ server: ${response.statusCode}');
      print(' Dữ liệu trả về: ${response.data}');

      if (response.statusCode == 200) {
        LoginResponse loginResponse = LoginResponse.fromJson(response.data);
        await Storage.saveToken(loginResponse.accessToken);

        emit(
          state.copyWith(
            isLoading: false,
            isLoginSuccess: true,
            status: LoginStatus.success,
          ),
        );
      } else {
        emit(
          state.copyWith(
            isLoading: false,
            isLoginSuccess: false,
            generalError: "Đã xảy ra lỗi, vui lòng thử lại sau.",
            status: LoginStatus.failure,
          ),
        );
      }
    } catch (e) {
      print('Lỗi khi gọi API: $e');
      emit(
        state.copyWith(
          isLoading: false,
          isLoginSuccess: false,
          generalError: e.toString(),
        ),
      );
    }
  }
}
