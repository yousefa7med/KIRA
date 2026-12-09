import 'package:kira/features/home/data/data_source/abs_home_data_source.dart';
import 'package:kira/features/home/data/models/report_details.dart';

class LocalHomeDataSource implements AbsHomeDataSource {
  LocalHomeDataSource();
  @override
  Future<List<ReportDetails>> getReportDetails() {
    // TODO: implement getReportDetails
    throw UnimplementedError();
  }

  Future<void> updateCache(List<ReportDetails> reports) async {}
}
