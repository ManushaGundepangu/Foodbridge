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
import '../foodbridge/food_category.dart' as _izqg14q3;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_offer_status.dart' as _i1dhnaw0;
import '../foodbridge/food_recovery_partner_category.dart' as _i2javfk6;
import '../foodbridge/food_recovery_safety_assessment.dart' as _iijzkgxq;
import '../foodbridge/food_rejection_reason.dart' as _i0uh972n;

abstract class FoodRecoveryPartnerOfferView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryPartnerOfferView._({
    required this.offerId,
    required this.caseId,
    required this.donationName,
    required this.foodCategory,
    required this.quantity,
    required this.quantityUnit,
    required this.pickupAddress,
    this.pickupInstructions,
    required this.expiresAt,
    required this.reason,
    required this.feedback,
    required this.safetyAssessment,
    required this.suitabilityNotes,
    required this.partnerCategory,
    required this.status,
    this.response,
    required this.offeredAt,
    this.respondedAt,
    this.collectedAt,
    this.collectionNotes,
  });

  factory FoodRecoveryPartnerOfferView({
    required int offerId,
    required int caseId,
    required String donationName,
    required _izqg14q3.FoodCategory foodCategory,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required String pickupAddress,
    String? pickupInstructions,
    required DateTime expiresAt,
    required _i0uh972n.FoodRejectionReason reason,
    required String feedback,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required _i2javfk6.FoodRecoveryPartnerCategory partnerCategory,
    required _i1dhnaw0.FoodRecoveryOfferStatus status,
    String? response,
    required DateTime offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
  }) = _FoodRecoveryPartnerOfferViewImpl;

  factory FoodRecoveryPartnerOfferView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryPartnerOfferView(
      offerId: jsonSerialization['offerId'] as int,
      caseId: jsonSerialization['caseId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      foodCategory: _izqg14q3.FoodCategory.fromJson(
        (jsonSerialization['foodCategory'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      pickupInstructions: jsonSerialization['pickupInstructions'] as String?,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      reason: _i0uh972n.FoodRejectionReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      feedback: jsonSerialization['feedback'] as String,
      safetyAssessment: _iijzkgxq.FoodRecoverySafetyAssessment.fromJson(
        (jsonSerialization['safetyAssessment'] as String),
      ),
      suitabilityNotes: jsonSerialization['suitabilityNotes'] as String,
      partnerCategory: _i2javfk6.FoodRecoveryPartnerCategory.fromJson(
        (jsonSerialization['partnerCategory'] as String),
      ),
      status: _i1dhnaw0.FoodRecoveryOfferStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      response: jsonSerialization['response'] as String?,
      offeredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['offeredAt'],
      ),
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
      collectionNotes: jsonSerialization['collectionNotes'] as String?,
    );
  }

  int offerId;

  int caseId;

  String donationName;

  _izqg14q3.FoodCategory foodCategory;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String pickupAddress;

  String? pickupInstructions;

  DateTime expiresAt;

  _i0uh972n.FoodRejectionReason reason;

  String feedback;

  _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment;

  String suitabilityNotes;

  _i2javfk6.FoodRecoveryPartnerCategory partnerCategory;

  _i1dhnaw0.FoodRecoveryOfferStatus status;

  String? response;

  DateTime offeredAt;

  DateTime? respondedAt;

  DateTime? collectedAt;

  String? collectionNotes;

  /// Returns a shallow copy of this [FoodRecoveryPartnerOfferView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryPartnerOfferView copyWith({
    int? offerId,
    int? caseId,
    String? donationName,
    _izqg14q3.FoodCategory? foodCategory,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? pickupAddress,
    String? pickupInstructions,
    DateTime? expiresAt,
    _i0uh972n.FoodRejectionReason? reason,
    String? feedback,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    _i2javfk6.FoodRecoveryPartnerCategory? partnerCategory,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    String? collectionNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryPartnerOfferView',
      'offerId': offerId,
      'caseId': caseId,
      'donationName': donationName,
      'foodCategory': foodCategory.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'expiresAt': expiresAt.toJson(),
      'reason': reason.toJson(),
      'feedback': feedback,
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'partnerCategory': partnerCategory.toJson(),
      'status': status.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryPartnerOfferView',
      'offerId': offerId,
      'caseId': caseId,
      'donationName': donationName,
      'foodCategory': foodCategory.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'expiresAt': expiresAt.toJson(),
      'reason': reason.toJson(),
      'feedback': feedback,
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'partnerCategory': partnerCategory.toJson(),
      'status': status.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryPartnerOfferViewImpl extends FoodRecoveryPartnerOfferView {
  _FoodRecoveryPartnerOfferViewImpl({
    required int offerId,
    required int caseId,
    required String donationName,
    required _izqg14q3.FoodCategory foodCategory,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required String pickupAddress,
    String? pickupInstructions,
    required DateTime expiresAt,
    required _i0uh972n.FoodRejectionReason reason,
    required String feedback,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required _i2javfk6.FoodRecoveryPartnerCategory partnerCategory,
    required _i1dhnaw0.FoodRecoveryOfferStatus status,
    String? response,
    required DateTime offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
  }) : super._(
         offerId: offerId,
         caseId: caseId,
         donationName: donationName,
         foodCategory: foodCategory,
         quantity: quantity,
         quantityUnit: quantityUnit,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         expiresAt: expiresAt,
         reason: reason,
         feedback: feedback,
         safetyAssessment: safetyAssessment,
         suitabilityNotes: suitabilityNotes,
         partnerCategory: partnerCategory,
         status: status,
         response: response,
         offeredAt: offeredAt,
         respondedAt: respondedAt,
         collectedAt: collectedAt,
         collectionNotes: collectionNotes,
       );

  /// Returns a shallow copy of this [FoodRecoveryPartnerOfferView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryPartnerOfferView copyWith({
    int? offerId,
    int? caseId,
    String? donationName,
    _izqg14q3.FoodCategory? foodCategory,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? pickupAddress,
    Object? pickupInstructions = _Undefined,
    DateTime? expiresAt,
    _i0uh972n.FoodRejectionReason? reason,
    String? feedback,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    _i2javfk6.FoodRecoveryPartnerCategory? partnerCategory,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    Object? response = _Undefined,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    Object? collectionNotes = _Undefined,
  }) {
    return FoodRecoveryPartnerOfferView(
      offerId: offerId ?? this.offerId,
      caseId: caseId ?? this.caseId,
      donationName: donationName ?? this.donationName,
      foodCategory: foodCategory ?? this.foodCategory,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      expiresAt: expiresAt ?? this.expiresAt,
      reason: reason ?? this.reason,
      feedback: feedback ?? this.feedback,
      safetyAssessment: safetyAssessment ?? this.safetyAssessment,
      suitabilityNotes: suitabilityNotes ?? this.suitabilityNotes,
      partnerCategory: partnerCategory ?? this.partnerCategory,
      status: status ?? this.status,
      response: response is String? ? response : this.response,
      offeredAt: offeredAt ?? this.offeredAt,
      respondedAt: respondedAt is _isc.UndefinedSentinel
          ? this.respondedAt
          : respondedAt,
      collectedAt: collectedAt is _isc.UndefinedSentinel
          ? this.collectedAt
          : collectedAt,
      collectionNotes: collectionNotes is String?
          ? collectionNotes
          : this.collectionNotes,
    );
  }
}
