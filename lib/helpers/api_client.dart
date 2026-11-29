import 'package:dio/dio.dart';

/// GANTI dengan API Endpoint project mockapi.io milik Anda.
/// URL wajib diakhiri tanda "/".
const String baseUrl = 'https://6b050dafdb01cf463607f533.mockapi.io/';

final Dio dio = Dio(
  BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ),
);

/// Error API dengan pesan yang bisa langsung ditampilkan ke pengguna.
class ApiException implements Exception {
  const ApiException(this.pesan);

  final String pesan;

  @override
  String toString() => pesan;
}

class ApiClient {
  Future<Response<dynamic>> get(String path) {
    return _kirim(() => dio.get<dynamic>(path));
  }

  Future<Response<dynamic>> post(String path, Object? data) {
    return _kirim(() => dio.post<dynamic>(path, data: data));
  }

  Future<Response<dynamic>> put(String path, Object? data) {
    return _kirim(() => dio.put<dynamic>(path, data: data));
  }

  Future<Response<dynamic>> delete(String path) {
    return _kirim(() => dio.delete<dynamic>(path));
  }

  Future<Response<dynamic>> _kirim(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw ApiException(_pesanError(e));
    }
  }

  String _pesanError(DioException e) {
    final int? status = e.response?.statusCode;
    if (status != null) {
      return 'Permintaan gagal (kode $status). '
          'Periksa baseUrl dan nama resource di mockapi.io.';
    }

    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        'Server terlalu lama merespons. Silakan coba lagi.',
      DioExceptionType.connectionError =>
        'Tidak dapat terhubung ke server. Periksa internet dan baseUrl.',
      _ => 'Terjadi kesalahan jaringan: ${e.message ?? e.type.name}',
    };
  }
}
