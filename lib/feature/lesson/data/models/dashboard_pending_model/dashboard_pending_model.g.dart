// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_pending_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardPendingModel _$DashboardPendingModelFromJson(
        Map<String, dynamic> json) =>
    _DashboardPendingModel(
      totalPending: (json['total_pending'] as num?)?.toInt(),
      pendingThisWeek: (json['pending_this_week'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DashboardPendingModelToJson(
        _DashboardPendingModel instance) =>
    <String, dynamic>{
      'total_pending': instance.totalPending,
      'pending_this_week': instance.pendingThisWeek,
    };
