import 'package:dio/dio.dart';
import 'package:kira/features/home/data/data_source/abs_home_data_source.dart';
import 'package:kira/features/home/data/models/report_details.dart';

class RemoteHomeDataSource implements AbsHomeDataSource {
  final Dio dio;

  RemoteHomeDataSource({required this.dio});

  @override
  Future<List<ReportDetails>> getReportDetails(String userId) async {
    // final response = await dio.get("path");
    // final List<ReportDetails> reportList = [];

    // for (var report in response.data["reports"]) {
    //   reportList.add(ReportDetails.fromJson(report));
    // }
    // return [];
    return [
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: false,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: false,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: false,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: false,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
      ReportDetails(
        title: "بيانات المبيعات",
        fileName: "fileName.csv",
        date: "6.اكتوبر",
        isCompleted: true,
        reportId: "reportId",
      ),
    ];
  }
}
