import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/signUp/data/signUp_request.dart';
import 'signUp_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpState());

  final Dio dio = Dio();

  void userNameChanged(String value) {
    emit(state.copyWith(userName: value, errorUsername: ''));
  }

  void passwordChanged(String value) {
    emit(state.copyWith(password: value, errorPassword: ''));
  }

  void firstNameChanged(String value) {
    emit(state.copyWith(firstName: value, errorFirstname: ''));
  }

  void lastNameChanged(String value) {
    emit(state.copyWith(lastName: value, errorLastname: ''));
  }

  void emailChanged(String value) {
    emit(state.copyWith(email: value, errorEmail: ''));
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(
      r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    );
    return regex.hasMatch(email);
  }

  bool _isValidPassword(String password) {
    // Ít nhất 6 ký tự, có 1 chữ hoa, 1 chữ thường và 1 số
    final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{6,}$');
    return regex.hasMatch(password);
  }

  bool _isValidName(String name) {
    final regex = RegExp(r"^[a-zA-ZÀ-ỹ\s'-]{2,}$"); // Cho phép tên tiếng Việt
    return regex.hasMatch(name);
  }

  bool _isValidUsername(String username) {
    final regex = RegExp(
      r'^[a-zA-Z0-9_]{4,}$',
    ); // Tối thiểu 4 ký tự, chỉ chữ/số/_
    return regex.hasMatch(username);
  }

  void validateUsername(String value) {
    if (!_isValidUsername(value)) {
      emit(state.copyWith(errorUsername: "Username không hợp lệ"));
    } else {
      emit(state.copyWith(errorUsername: ''));
    }
  }

  void validatePassword(String value) {
    if (!_isValidPassword(value)) {
      emit(
        state.copyWith(
          errorPassword:
              "Mật khẩu phải có ít nhất 6 ký tự, chứa 1 chữ hoa, 1 chữ thường và 1 số",
        ),
      );
    } else {
      emit(state.copyWith(errorPassword: ''));
    }
  }

  void validateFirstname(String value) {
    if (!_isValidName(value)) {
      emit(state.copyWith(errorFirstname: "Firstname không hợp lệ"));
    } else {
      emit(state.copyWith(errorFirstname: ''));
    }
  }

  void validateLastname(String value) {
    if (!_isValidName(value)) {
      emit(state.copyWith(errorLastname: "Lastname không hợp lệ"));
    } else {
      emit(state.copyWith(errorLastname: ''));
    }
  }

  void validateEmail(String value) {
    if (!_isValidEmail(value)) {
      emit(state.copyWith(errorEmail: "Email không đúng định dạng"));
    } else {
      emit(state.copyWith(errorEmail: ''));
    }
  }

  void clearError() {
    emit(state.copyWith(generalError: ''));
  }

  Future<void> signUp() async {
    if (state.errorEmail == '' &&
        state.errorUsername == '' &&
        state.errorPassword == '' &&
        state.errorFirstname == '' &&
        state.errorLastname == '') {
      try {
        emit(state.copyWith(isLoading: true, generalError: ''));

        final response = await dio.post(
          "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/auth-service/register",
          data: SignupRequest(
            username: state.userName,
            email: state.email,
            firstName: state.firstName,
            lastName: state.lastName,
            password: state.password,
          ).toJson(),
        );

        if (response.statusCode == 201) {
          emit(state.copyWith(isLoading: false, isSignUpSuccess: true));
        } else {
          emit(
            state.copyWith(
              isLoading: false,
              isSignUpSuccess: false,
              generalError: "Đăng ký thất bại. Vui lòng thử lại.",
            ),
          );
        }
      } on DioException catch (e) {
        String message = "Đã xảy ra lỗi không xác định.";

        if (e.response?.statusCode == 400) {
          message = "Thông tin không hợp lệ. Vui lòng kiểm tra lại.";
        } else if (e.response?.statusCode == 409) {
          message = "Email hoặc username đã tồn tại.";
        } else if (e.response?.statusCode == 500) {
          message = "Lỗi máy chủ. Vui lòng thử lại sau.";
        } else if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout) {
          message = "Kết nối mạng thất bại. Vui lòng kiểm tra Internet.";
        }

        emit(
          state.copyWith(
            isLoading: false,
            isSignUpSuccess: false,
            generalError: message,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            isLoading: false,
            isSignUpSuccess: false,
            generalError: "Lỗi không xác định: ${e.toString()}",
          ),
        );
      }
    } else {
      emit(
        state.copyWith(
          generalError:
              "Vui lòng điền đầy đủ thông tin hợp lệ trước khi đăng ký.",
        ),
      );
    }
  }
}
