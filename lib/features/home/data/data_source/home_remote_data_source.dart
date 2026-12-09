import 'package:dio/dio.dart';
import 'package:kira/features/home/data/data_source/home_data_source_abs.dart';
import 'package:kira/features/home/data/models/report_details.dart';

class HomeRemoteDataSource implements HomeDataSourceAbs {
  final Dio dio;

  HomeRemoteDataSource({required this.dio});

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
