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
import 'package:foodbridge_client/src/protocol/protocol.dart' as _ilycpngl;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_admin_offer_view.dart' as _i2tlr9a9;
import '../foodbridge/food_recovery_case_status.dart' as _idm346en;
import '../foodbridge/food_recovery_outcome.dart' as _ikawurae;
import '../foodbridge/food_recovery_safety_assessment.dart' as _iijzkgxq;

abstract class FoodRecoveryCaseView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryCaseView._({
    required this.caseId,
    required this.reportId,
    required this.donationName,
    required this.quantity,
    required this.quantityUnit,
    required this.safetyAssessment,
    required this.suitabilityNotes,
    required this.collectionAddress,
    this.collectionInstructions,
    required this.status,
    this.outcome,
    this.outcomeNotes,
    required this.offers,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FoodRecoveryCaseView({
    required int caseId,
    required int reportId,
    required String donationName,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    required _idm346en.FoodRecoveryCaseStatus status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    required List<_i2tlr9a9.FoodRecoveryAdminOfferView> offers,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FoodRecoveryCaseViewImpl;

  factory FoodRecoveryCaseView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryCaseView(
      caseId: jsonSerialization['caseId'] as int,
      reportId: jsonSerialization['reportId'] as int,
      donationName: jsonSerialization['donationName'] as String,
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
      status: _idm346en.FoodRecoveryCaseStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      outcome: jsonSerialization['outcome'] == null
          ? null
          : _ikawurae.FoodRecoveryOutcome.fromJson(
              (jsonSerialization['outcome'] as String),
            ),
      outcomeNotes: jsonSerialization['outcomeNotes'] as String?,
      offers: _ilycpngl.Protocol()
          .deserialize<List<_i2tlr9a9.FoodRecoveryAdminOfferView>>(
            jsonSerialization['offers'],
          ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int caseId;

  int reportId;

  String donationName;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment;

  String suitabilityNotes;

  String collectionAddress;

  String? collectionInstructions;

  _idm346en.FoodRecoveryCaseStatus status;

  _ikawurae.FoodRecoveryOutcome? outcome;

  String? outcomeNotes;

  List<_i2tlr9a9.FoodRecoveryAdminOfferView> offers;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryCaseView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryCaseView copyWith({
    int? caseId,
    int? reportId,
    String? donationName,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    List<_i2tlr9a9.FoodRecoveryAdminOfferView>? offers,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryCaseView',
      'caseId': caseId,
      'reportId': reportId,
      'donationName': donationName,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (outcomeNotes != null) 'outcomeNotes': outcomeNotes,
      'offers': offers.toJson(valueToJson: (v) => v.toJson()),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryCaseView',
      'caseId': caseId,
      'reportId': reportId,
      'donationName': donationName,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (outcome != null) 'outcome': outcome?.toJson(),
      if (outcomeNotes != null) 'outcomeNotes': outcomeNotes,
      'offers': offers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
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

class _FoodRecoveryCaseViewImpl extends FoodRecoveryCaseView {
  _FoodRecoveryCaseViewImpl({
    required int caseId,
    required int reportId,
    required String donationName,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    required _idm346en.FoodRecoveryCaseStatus status,
    _ikawurae.FoodRecoveryOutcome? outcome,
    String? outcomeNotes,
    required List<_i2tlr9a9.FoodRecoveryAdminOfferView> offers,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         caseId: caseId,
         reportId: reportId,
         donationName: donationName,
         quantity: quantity,
         quantityUnit: quantityUnit,
         safetyAssessment: safetyAssessment,
         suitabilityNotes: suitabilityNotes,
         collectionAddress: collectionAddress,
         collectionInstructions: collectionInstructions,
         status: status,
         outcome: outcome,
         outcomeNotes: outcomeNotes,
         offers: offers,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryCaseView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryCaseView copyWith({
    int? caseId,
    int? reportId,
    String? donationName,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    Object? collectionInstructions = _Undefined,
    _idm346en.FoodRecoveryCaseStatus? status,
    Object? outcome = _Undefined,
    Object? outcomeNotes = _Undefined,
    List<_i2tlr9a9.FoodRecoveryAdminOfferView>? offers,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryCaseView(
      caseId: caseId ?? this.caseId,
      reportId: reportId ?? this.reportId,
      donationName: donationName ?? this.donationName,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      safetyAssessment: safetyAssessment ?? this.safetyAssessment,
      suitabilityNotes: suitabilityNotes ?? this.suitabilityNotes,
      collectionAddress: collectionAddress ?? this.collectionAddress,
      collectionInstructions: collectionInstructions is String?
          ? collectionInstructions
          : this.collectionInstructions,
      status: status ?? this.status,
      outcome: outcome is _ikawurae.FoodRecoveryOutcome?
          ? outcome
          : this.outcome,
      outcomeNotes: outcomeNotes is String? ? outcomeNotes : this.outcomeNotes,
      offers: offers ?? this.offers.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
