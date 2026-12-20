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
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_case_status.dart' as _idm346en;
import '../foodbridge/food_recovery_outcome.dart' as _ikawurae;
import '../foodbridge/food_recovery_safety_assessment.dart' as _iijzkgxq;

abstract class FoodRecoveryCase
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryCase._({
    this.id,
    required this.reportId,
    required this.quantity,
    required this.quantityUnit,
    required this.safetyAssessment,
    required this.suitabilityNotes,
    required this.collectionAddress,
    this.collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    this.finalOutcome,
    this.finalOutcomeNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _idm346en.FoodRecoveryCaseStatus.awaitingOffers,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRecoveryCase({
    int? id,
    required int reportId,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodRecoveryCaseImpl;

  factory FoodRecoveryCase.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRecoveryCase(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      safetyAssessment: _iijzkgxq.FoodRecoverySafetyAssessment.fromJson(
        (jsonSerialization['safetyAssessment'] as String),
      ),
      suitabilityNotes: jsonSerialization['suitabilityNotes'] as String,
      collectionAddress: jsonSerialization['collectionAddress'] as String,
      collectionInstructions:
          jsonSerialization['collectionInstructions'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _idm346en.FoodRecoveryCaseStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      finalOutcome: jsonSerialization['finalOutcome'] == null
          ? null
          : _ikawurae.FoodRecoveryOutcome.fromJson(
              (jsonSerialization['finalOutcome'] as String),
            ),
      finalOutcomeNotes: jsonSerialization['finalOutcomeNotes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int reportId;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment;

  String suitabilityNotes;

  String collectionAddress;

  String? collectionInstructions;

  _idm346en.FoodRecoveryCaseStatus status;

  _ikawurae.FoodRecoveryOutcome? finalOutcome;

  String? finalOutcomeNotes;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryCase copyWith({
    int? id,
    int? reportId,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryCase',
      if (id != null) 'id': id,
      'reportId': reportId,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (finalOutcome != null) 'finalOutcome': finalOutcome?.toJson(),
      if (finalOutcomeNotes != null) 'finalOutcomeNotes': finalOutcomeNotes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryCase',
      if (id != null) 'id': id,
      'reportId': reportId,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (finalOutcome != null) 'finalOutcome': finalOutcome?.toJson(),
      if (finalOutcomeNotes != null) 'finalOutcomeNotes': finalOutcomeNotes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryCaseImpl extends FoodRecoveryCase {
  _FoodRecoveryCaseImpl({
    int? id,
    required int reportId,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         reportId: reportId,
         quantity: quantity,
         quantityUnit: quantityUnit,
         safetyAssessment: safetyAssessment,
         suitabilityNotes: suitabilityNotes,
         collectionAddress: collectionAddress,
         collectionInstructions: collectionInstructions,
         status: status,
         finalOutcome: finalOutcome,
         finalOutcomeNotes: finalOutcomeNotes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryCase copyWith({
    Object? id = _Undefined,
    int? reportId,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    Object? collectionInstructions = _Undefined,
    _idm346en.FoodRecoveryCaseStatus? status,
    Object? finalOutcome = _Undefined,
    Object? finalOutcomeNotes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryCase(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      safetyAssessment: safetyAssessment ?? this.safetyAssessment,
      suitabilityNotes: suitabilityNotes ?? this.suitabilityNotes,
      collectionAddress: collectionAddress ?? this.collectionAddress,
      collectionInstructions: collectionInstructions is String?
          ? collectionInstructions
          : this.collectionInstructions,
      status: status ?? this.status,
      finalOutcome: finalOutcome is _ikawurae.FoodRecoveryOutcome?
          ? finalOutcome
          : this.finalOutcome,
      finalOutcomeNotes: finalOutcomeNotes is String?
          ? finalOutcomeNotes
          : this.finalOutcomeNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
