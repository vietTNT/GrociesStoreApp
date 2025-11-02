import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_up_log_in_product_detail/account/data/account_response.dart';
import 'package:sign_up_log_in_product_detail/account/cubit/account_state.dart';
import 'package:sign_up_log_in_product_detail/storage/storage.dart';

class AccountCubit extends Cubit<AccountState> {
  AccountCubit()
    : super(
        const AccountState(
          avatarPath: "assets/images/avatar.png",
          userName: "Đang tải...",
          userEmail: "Đang tải...",
          isAccessActive: false,
        ),
      );

  final Dio _dio = Dio();

  void clearError() {
    emit(state.copyWith(generalError: ''));
  }

  ///  Lấy thông tin tài khoản người dùng
  Future<void> fetchAccount() async {
    emit(state.copyWith(isLoading: true, generalError: ''));

    try {
      // Lấy token
      final String? token = await Storage.getToken();

      if (token == null || token.isEmpty) {
        emit(
          state.copyWith(
            isAccessActive: false,
            generalError: "Chưa đăng nhập hoặc token không hợp lệ.",
            isLoading: false,
          ),
        );
        return;
      }

      emit(state.copyWith(isAccessActive: true));

      //  Gửi request
      final response = await _dio.get(
        "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/user-service/me",
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        final accountResponse = AccountResponse.fromJson(response.data);

        emit(
          state.copyWith(
            userEmail: accountResponse.email,
            userName: accountResponse.username,
            avatarPath: accountResponse.avatarPath.isNotEmpty
                ? accountResponse.avatarPath
                : "assets/images/avatar.png",
            generalError: '',
            isLoading: false,
            status: AccountStatus.success,
          ),
        );

        print(" Đã tải thông tin tài khoản:");
        print(" ${accountResponse.username}");
        print(" ${accountResponse.email}");
      } else {
        emit(
          state.copyWith(
            generalError: "Lỗi server: ${response.statusCode}",
            isLoading: false,
            status: AccountStatus.failure,
          ),
        );
      }
    } on DioException catch (e) {
      String message = "Không thể kết nối tới server.";

      if (e.response?.statusCode == 401) {
        message = "Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.";
        await deleteToken();
        emit(state.copyWith(isAccessActive: false));
      } else if (e.response?.statusCode == 500) {
        message = "Lỗi máy chủ. Vui lòng thử lại sau.";
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        message = "Kết nối mạng không ổn định.";
      }

      emit(
        state.copyWith(
          generalError: message,
          isLoading: false,
          status: AccountStatus.failure,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          generalError: "Lỗi không xác định: ${e.toString()}",
          isLoading: false,
          status: AccountStatus.failure,
        ),
      );
    }
  }

  ///  Xoá token khi logout
  Future<void> deleteToken() async {
    await Storage.removeToken();
  }

  ///  Yêu cầu hiển thị dialog xác nhận logout
  void logoutRequested() {
    emit(state.copyWith(logoutStatus: LogoutStatus.showConfirmation));
  }

  ///  Xác nhận logout: xoá token, reset trạng thái
  Future<void> confirmLogout() async {
    await deleteToken();
    emit(
      state.copyWith(
        logoutStatus: LogoutStatus.loggedOut,
        isAccessActive: false,
        userName: "Đang tải...",
        userEmail: "Đang tải...",
        avatarPath: "assets/images/avatar.png",
      ),
    );
  }

  ///  Reset trạng thái logout (khi dialog đóng)
  void resetLogoutStatus() {
    emit(state.copyWith(logoutStatus: LogoutStatus.none));
  }

  ///  Xử lý chuyển tab
  void onTabTapped(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  ///  Xoá tất cả scan của người dùng
  Future<void> deleteAllScan() async {
    emit(state.copyWith(isLoading: true, generalError: ''));

    try {
      final String? token = await Storage.getToken();
      if (token == null || token.isEmpty) {
        emit(
          state.copyWith(
            generalError: 'Chưa đăng nhập hoặc token không hợp lệ.',
            isLoading: false,
          ),
        );
        return;
      }

      final response = await _dio.delete(
        "https://us-central1-skin-scanner-3c419.cloudfunctions.net/base/v1/scan-service/scans",
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        emit(state.copyWith(isLoading: false, generalError: 'DELETE_SUCCESS'));
      } else {
        emit(state.copyWith(isLoading: false, generalError: 'DELETE_FAILED'));
      }
    } on DioException catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          generalError: e.response?.statusCode == 401
              ? 'Phiên đăng nhập đã hết hạn.'
              : 'Không thể xóa dữ liệu. Lỗi mạng hoặc server.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          generalError: 'Lỗi không xác định: ${e.toString()}',
        ),
      );
    }
  }
}
