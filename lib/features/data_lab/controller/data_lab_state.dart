part of 'data_lab_cubit.dart';

sealed class DataLabState {}

final class DataLabInitial extends DataLabState {}

final class DataUploading extends DataLabState {}

final class FilePickingSuccess extends DataLabState {}

final class FilePickingError extends DataLabState {
  final String msg;

  FilePickingError({required this.msg});
}

final class DataUploadingError extends DataLabState {
  final String msg;

  DataUploadingError({required this.msg});
}
