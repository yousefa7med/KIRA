import 'package:kira/features/home/data/models/report_details.dart';
import 'package:kira/objectbox.g.dart';

class ObjectBoxService {
  late final Store store;
  late final Box<ReportDetails> reportDetailsBox;
  Future<void> init() async {
    store = await openStore();
    reportDetailsBox = store.box();
  }
}
