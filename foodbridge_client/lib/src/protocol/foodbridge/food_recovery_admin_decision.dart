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
import '../foodbridge/food_recovery_admin_action.dart' as _i0v0et63;

abstract class FoodRecoveryAdminDecision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryAdminDecision._({
    this.id,
    this.reportId,
    this.recoveryCaseId,
    this.partnerId,
    required this.action,
    required this.decision,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory FoodRecoveryAdminDecision({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    DateTime? createdAt,
  }) = _FoodRecoveryAdminDecisionImpl;

  factory FoodRecoveryAdminDecision.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryAdminDecision(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int?,
      recoveryCaseId: jsonSerialization['recoveryCaseId'] as int?,
      partnerId: jsonSerialization['partnerId'] as int?,
      action: _i0v0et63.FoodRecoveryAdminAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      decision: jsonSerialization['decision'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? reportId;

  int? recoveryCaseId;

  int? partnerId;

  _i0v0et63.FoodRecoveryAdminAction action;

  String decision;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodRecoveryAdminDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryAdminDecision copyWith({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryAdminDecision',
      if (id != null) 'id': id,
      if (reportId != null) 'reportId': reportId,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      if (partnerId != null) 'partnerId': partnerId,
      'action': action.toJson(),
      'decision': decision,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryAdminDecision',
      if (id != null) 'id': id,
      if (reportId != null) 'reportId': reportId,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      if (partnerId != null) 'partnerId': partnerId,
      'action': action.toJson(),
      'decision': decision,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryAdminDecisionImpl extends FoodRecoveryAdminDecision {
  _FoodRecoveryAdminDecisionImpl({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         recoveryCaseId: recoveryCaseId,
         partnerId: partnerId,
         action: action,
         decision: decision,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryAdminDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryAdminDecision copyWith({
    Object? id = _Undefined,
    Object? reportId = _Undefined,
    Object? recoveryCaseId = _Undefined,
    Object? partnerId = _Undefined,
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return FoodRecoveryAdminDecision(
      id: id is int? ? id : this.id,
      reportId: reportId is int? ? reportId : this.reportId,
      recoveryCaseId: recoveryCaseId is int?
          ? recoveryCaseId
          : this.recoveryCaseId,
      partnerId: partnerId is int? ? partnerId : this.partnerId,
      action: action ?? this.action,
      decision: decision ?? this.decision,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
