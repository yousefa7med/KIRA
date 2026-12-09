import 'package:objectbox/objectbox.dart';

@Entity()
class ReportDetails {
  @Id()
  int id = 0;
  @Index()
  String userId;

  final String title;
  final String fileName;
  final String date;
  final bool isCompleted;
  final String reportId;

  ReportDetails({
    required this.title,
    required this.fileName,
    required this.date,
    required this.isCompleted,
    required this.reportId,
    this.userId = "",
  });

  factory ReportDetails.fromJson(Map<String, dynamic> json) {
    return ReportDetails(
      title: "sales data",
      fileName: "fileName.csv",
      date: "6.اكتوبر",
      isCompleted: true,
      reportId: "reportId",
    );
  }
}
