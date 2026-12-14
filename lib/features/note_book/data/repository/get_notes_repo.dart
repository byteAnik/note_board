import 'package:dio/dio.dart';
import 'package:notic_board_app/core/base_response/api_response.dart';
import 'package:notic_board_app/core/network/remote/dio/dio_client.dart';
import 'package:notic_board_app/core/network/remote/exception/api_error_handler.dart';
import 'package:notic_board_app/util/app_constants/app_constants.dart';

class GetNotesRepo {
  final DioClient dioClient;
  GetNotesRepo({required this.dioClient});

  /// GET /notices, or GET /notices?filter=unread when [unreadOnly] is true.
  Future<ApiResponse> getNotices({bool unreadOnly = false}) async {
    try {
      final Response response = await dioClient.get(
        AppConstants.notices,
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// POST /notices/{id}/read
  Future<ApiResponse> markNoticeRead({required String id}) async {
    try {
      final Response response = await dioClient.post(
        AppConstants.markNoticeRead(id: id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// POST /notices/read-all
  Future<ApiResponse> markAllNoticesRead() async {
    try {
      final Response response = await dioClient.post(
        AppConstants.markAllNoticesRead,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
}
