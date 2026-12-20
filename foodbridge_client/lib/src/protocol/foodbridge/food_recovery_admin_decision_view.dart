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

abstract class FoodRecoveryAdminDecisionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryAdminDecisionView._({
    required this.action,
    required this.decision,
    this.notes,
    required this.createdAt,
  });

  factory FoodRecoveryAdminDecisionView({
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    required DateTime createdAt,
  }) = _FoodRecoveryAdminDecisionViewImpl;

  factory FoodRecoveryAdminDecisionView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryAdminDecisionView(
      action: _i0v0et63.FoodRecoveryAdminAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      decision: jsonSerialization['decision'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  _i0v0et63.FoodRecoveryAdminAction action;

  String decision;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodRecoveryAdminDecisionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryAdminDecisionView copyWith({
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryAdminDecisionView',
      'action': action.toJson(),
      'decision': decision,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryAdminDecisionView',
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

class _FoodRecoveryAdminDecisionViewImpl extends FoodRecoveryAdminDecisionView {
  _FoodRecoveryAdminDecisionViewImpl({
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         action: action,
         decision: decision,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryAdminDecisionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryAdminDecisionView copyWith({
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return FoodRecoveryAdminDecisionView(
      action: action ?? this.action,
      decision: decision ?? this.decision,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
