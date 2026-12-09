import 'package:kira/features/home/data/models/report_details.dart';

abstract class AbsHomeDataSource {
Future<List<ReportDetails>> getReportDetails(String userId);
}
