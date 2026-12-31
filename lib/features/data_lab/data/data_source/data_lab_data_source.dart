import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:kira/features/data_lab/data/models/time_line_step.dart';

class DataLabDataSource {
  final Dio dio;

  DataLabDataSource({required this.dio});

  Future<Map<String, dynamic>> uploadData(FormData formData) async {
    final response = await dio.post("path");
    return response.data;
  }

  Future<Map<String, dynamic>> chooseKpisAndLogo(FormData formData) async {
    final response = await dio.post("path");
    return response.data;
  }

  Stream<TimelineStep> getAIProgress(String jobID) async* {
    final response = await dio.get<ResponseBody>(
      "path",
      options: Options(
        responseType: ResponseType.stream,
        headers: {'Accept': 'text/event-stream', 'Cache-Control': 'no-cache'},
        receiveTimeout: Duration.zero,
      ),
    );

    final stream = response.data!.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());
    final dataLines = <String>[];

    await for (final line in stream) {
      if (line.isEmpty) {
        if (dataLines.isEmpty) continue;

        final json = jsonDecode(dataLines.join('\n'));

        dataLines.clear();

        yield TimelineStep(
          number: json['number'],
          title: json['title'],
          subtitle: json['subtitle'],
        );

        continue;
      }

      if (line.startsWith('data:')) {
        dataLines.add(line.substring(5).trimLeft());
      }
    }
  }
}
