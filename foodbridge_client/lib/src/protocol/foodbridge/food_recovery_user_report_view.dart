/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../foodbridge/food_recovery_outcome.dart' as _ikawurae;
import '../foodbridge/food_rejection_reason.dart' as _i0uh972n;
import '../foodbridge/food_rejection_report_status.dart' as _ipyi3fh0;

abstract class FoodRecoveryUserReportView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryUserReportView._({
    required this.reportId,
    required this.recipientFoodRequestId,
    required this.donationName,
    required this.recipientName,
    required this.recipientOrganizationName,
    required this.reason,
    required this.description,
    this.photoReference,
    required this.status,
    this.outcome,
    this.outcomeNotes,
    required this.updatedAt,
  });

  factory FoodRecoveryUserReportView({
    required int reportId,
    required int recipientFoodRequestId,
    required String donationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    required _ipyi3fh0.FoodRejectionReportStatus status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    required DateTime updatedAt,
  }) = _FoodRecoveryUserReportViewImpl;

  factory FoodRecoveryUserReportView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryUserReportView(
      reportId: jsonSerialization['reportId'] as int,
      recipientFoodRequestId:
          jsonSerialization['recipientFoodRequestId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      recipientName: jsonSerialization['recipientName'] as String,
      recipientOrganizationName:
          jsonSerialization['recipientOrganizationName'] as String,
      reason: _i0uh972n.FoodRejectionReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      description: jsonSerialization['description'] as String,
      photoReference: jsonSerialization['photoReference'] as String?,
      status: _ipyi3fh0.FoodRejectionReportStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      outcome: jsonSerialization['outcome'] == null
          ? null
          : _ikawurae.FoodRecoveryOutcome.fromJson(
              (jsonSerialization['outcome'] as String),
            ),
      outcomeNotes: jsonSerialization['outcomeNotes'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int reportId;

  int recipientFoodRequestId;

  String donationName;

  String recipientName;

  String recipientOrganizationName;

  _i0uh972n.FoodRejectionReason reason;

  String description;

  String? photoReference;

  _ipyi3fh0.FoodRejectionReportStatus status;

  _ikawurae.FoodRecoveryOutcome? outcome;

  String? outcomeNotes;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryUserReportView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryUserReportView copyWith({
    int? reportId,
    int? recipientFoodRequestId,
    String? donationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    String? photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryUserReportView',
      'reportId': reportId,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationName': donationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (outcomeNotes != null) 'outcomeNotes': outcomeNotes,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryUserReportView',
      'reportId': reportId,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationName': donationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (outcomeNotes != null) 'outcomeNotes': outcomeNotes,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryUserReportViewImpl extends FoodRecoveryUserReportView {
  _FoodRecoveryUserReportViewImpl({
    required int reportId,
    required int recipientFoodRequestId,
    required String donationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    required _ipyi3fh0.FoodRejectionReportStatus status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    required DateTime updatedAt,
  }) : super._(
         reportId: reportId,
         recipientFoodRequestId: recipientFoodRequestId,
         donationName: donationName,
         recipientName: recipientName,
         recipientOrganizationName: recipientOrganizationName,
         reason: reason,
         description: description,
         photoReference: photoReference,
         status: status,
         outcome: outcome,
         outcomeNotes: outcomeNotes,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryUserReportView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryUserReportView copyWith({
    int? reportId,
    int? recipientFoodRequestId,
    String? donationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    Object? photoReference = _Undefined,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    Object? outcome = _Undefined,
    Object? outcomeNotes = _Undefined,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryUserReportView(
      reportId: reportId ?? this.reportId,
      recipientFoodRequestId:
          recipientFoodRequestId ?? this.recipientFoodRequestId,
      donationName: donationName ?? this.donationName,
      recipientName: recipientName ?? this.recipientName,
      recipientOrganizationName:
          recipientOrganizationName ?? this.recipientOrganizationName,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      photoReference: photoReference is String?
          ? photoReference
          : this.photoReference,
      status: status ?? this.status,
      outcome: outcome is _ikawurae.FoodRecoveryOutcome?
          ? outcome
          : this.outcome,
      outcomeNotes: outcomeNotes is String? ? outcomeNotes : this.outcomeNotes,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
