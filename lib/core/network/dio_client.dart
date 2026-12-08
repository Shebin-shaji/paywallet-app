import 'package:paywallet_app/core/constants/api_constants.dart';

/// Lightweight HTTP client placeholder ready to be backed by `dio` when added.
class DioClient {
  DioClient({this.baseUrl = ApiConstants.baseUrl});

  final String baseUrl;

  Future<Map<String, dynamic>> get(String path) async {
    return <String, dynamic>{'path': path, 'status': 'ok'};
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    return <String, dynamic>{'path': path, 'data': data, 'status': 'ok'};
  }
}

