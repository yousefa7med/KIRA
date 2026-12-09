import 'package:kira/core/cache_services/object_box/object_box_service.dart';
import 'package:kira/features/home/data/data_source/home_data_source_abs.dart';
import 'package:kira/features/home/data/models/report_details.dart';
import 'package:kira/objectbox.g.dart';

class HomeLocalDataSource implements HomeDataSourceAbs {
  final ObjectBoxService _objectBox;

  HomeLocalDataSource({required this._objectBox});

  @override
  Future<List<ReportDetails>> getReportDetails(String userId) async {
    final query = _objectBox.reportDetailsBox
        .query(ReportDetails_.userId.equals(userId))
        .build();
    final list = query.find();
    query.close();
    return list;
  }

  void updateCache(List<ReportDetails> reports) {
    _objectBox.reportDetailsBox.putMany(reports);
  }
}
