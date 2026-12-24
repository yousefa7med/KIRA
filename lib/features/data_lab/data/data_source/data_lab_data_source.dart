import 'package:dio/dio.dart';

class DataLabDataSource {
  final Dio dio;

  DataLabDataSource({required this.dio});

  Future<Map<String, dynamic>> uploadData(FormData formData) async {
    final response = await dio.post("path");
    return response.data;
  }
}
