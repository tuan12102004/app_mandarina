import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/dashboard_pending_entity.dart';

part 'dashboard_pending_model.freezed.dart';
part 'dashboard_pending_model.g.dart';

@freezed
sealed class DashboardPendingModel with _$DashboardPendingModel {
  const factory DashboardPendingModel({
    @JsonKey(name: 'total_pending') required int? totalPending,
    @JsonKey(name: 'pending_this_week') required int? pendingThisWeek,
  }) = _DashboardPendingModel;

  factory DashboardPendingModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardPendingModelFromJson(json);
}
extension DashboardPendingModelX on DashboardPendingModel {
  DashboardPendingEntity get toEntity {
    return DashboardPendingEntity(
      totalPending: totalPending,
      pendingThisWeek: pendingThisWeek,
    );
  }
}
