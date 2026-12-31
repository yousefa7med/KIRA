part of 'data_lab_cubit.dart';

sealed class DataLabState {}

final class DataLabInitial extends DataLabState {}

final class DataUploading extends DataLabState {}

final class AiTimeLineUpdated extends DataLabState {
  final List<TimelineStep> timeLineList;

  AiTimeLineUpdated({required this.timeLineList});
}

final class AiProgressDone extends DataLabState {}

// <<<<<<<<<<<<<<<<<<<<< Errors >>>>>>>>>>>>>>>>>>>>>
final class AiTimeLineError extends DataLabState {
  final List<TimelineStep> timeLineList;
  final String errMsg;
  AiTimeLineError({required this.timeLineList, required this.errMsg});
}

final class FilePickingError extends DataLabState {
  final String msg;

  FilePickingError({required this.msg});
}

final class DataUploadingError extends DataLabState {
  final String msg;

  DataUploadingError({required this.msg});
}
