class ReportDetails {
  final String title;
  final String fileName;
  final DateTime date;
  final bool isCompleted;
  final String reportId;

  ReportDetails({
    required this.title,
    required this.fileName,
    required this.date,
    required this.isCompleted, required this.reportId,
  });
}
