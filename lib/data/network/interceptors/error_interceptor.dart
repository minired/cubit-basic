import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('Type: ${err.type}');
    print('Message: ${err.message}');
    print('Error Object: ${err.error}');
    print('Response Data: ${err.response?.data}');
    print('Status Code: ${err.response?.statusCode}');
    print('StackTrace:');
    print(err.stackTrace);
    final errorResponse = _handleError(err);

    // 표준 에러 포맷으로 변환
    final modifiedError = DioException(
      requestOptions: err.requestOptions,
      response: Response(
        requestOptions: err.requestOptions,
        data: errorResponse,
        statusCode: err.response?.statusCode,
      ),
      type: err.type,
      error: err.error,
    );

    super.onError(modifiedError, handler);
  }

  Map<String, dynamic> _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return {
          'code': 408,
          'message': '요청 시간이 초과되었습니다. 네트워크 연결을 확인해주세요.',
        };

      case DioExceptionType.badResponse:
        return {
          'code': error.response?.statusCode ?? 500,
          'message': _getErrorMessage(error.response?.statusCode),
        };

      case DioExceptionType.connectionError:
        return {
          'code': 0,
          'message': '네트워크 연결에 실패했습니다. 인터넷 연결을 확인해주세요.',
        };

      case DioExceptionType.cancel:
        return {
          'code': -1,
          'message': '요청이 취소되었습니다.',
        };

      default:
        return {
          'code': 500,
          'message': '알 수 없는 오류가 발생했습니다.',
        };
    }
  }

  String _getErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return '잘못된 요청입니다.';
      case 401:
        return '인증이 필요합니다.';
      case 403:
        return '접근 권한이 없습니다.';
      case 404:
        return '요청한 리소스를 찾을 수 없습니다.';
      case 500:
        return '서버 오류가 발생했습니다.';
      case 503:
        return '서비스를 일시적으로 사용할 수 없습니다.';
      default:
        return '오류가 발생했습니다. (코드: $statusCode)';
    }
  }
}