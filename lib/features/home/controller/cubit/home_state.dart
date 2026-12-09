part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeCubitInitial extends HomeState {}

final class HomeConnectionError extends HomeState {
  final Failure failure;

  HomeConnectionError({required this.failure});
}

final class ReportDetailsLoading extends HomeState {}

final class ReportDetailsSuccess extends HomeState {
  final List<ReportDetails> reports;

  ReportDetailsSuccess copyWith(List<ReportDetails>? reports) =>
      ReportDetailsSuccess(reports: reports ?? this.reports);

  ReportDetailsSuccess({required this.reports});
}

final class ReportDetailsErrorMsg extends HomeState {
  final String msg;
  ReportDetailsErrorMsg({required this.msg});
}
