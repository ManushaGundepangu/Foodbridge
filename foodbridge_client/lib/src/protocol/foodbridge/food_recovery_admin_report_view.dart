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
import '../foodbridge/food_category.dart' as _izqg14q3;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_admin_decision_view.dart' as _itl2sdj4;
import '../foodbridge/food_rejection_reason.dart' as _i0uh972n;
import '../foodbridge/food_rejection_report_status.dart' as _ipyi3fh0;
import '../foodbridge/food_type.dart' as _iorawfoy;

abstract class FoodRecoveryAdminReportView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryAdminReportView._({
    required this.reportId,
    required this.recipientFoodRequestId,
    required this.donationId,
    required this.donationName,
    required this.foodCategory,
    required this.foodType,
    required this.quantity,
    required this.quantityUnit,
    required this.donorOrganizationName,
    required this.recipientName,
    required this.recipientOrganizationName,
    required this.reason,
    required this.description,
    this.photoReference,
    required this.status,
    required this.preparationAt,
    required this.expiresAt,
    required this.pickupAddress,
    this.pickupInstructions,
    this.recoveryCaseId,
    required this.decisions,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FoodRecoveryAdminReportView({
    required int reportId,
    required int recipientFoodRequestId,
    required int donationId,
    required String donationName,
    required _izqg14q3.FoodCategory foodCategory,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required String donorOrganizationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    required _ipyi3fh0.FoodRejectionReportStatus status,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    int? recoveryCaseId,
    required List<_itl2sdj4.FoodRecoveryAdminDecisionView> decisions,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FoodRecoveryAdminReportViewImpl;

  factory FoodRecoveryAdminReportView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryAdminReportView(
      reportId: jsonSerialization['reportId'] as int,
      recipientFoodRequestId:
          jsonSerialization['recipientFoodRequestId'] as int,
      donationId: jsonSerialization['donationId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      foodCategory: _izqg14q3.FoodCategory.fromJson(
        (jsonSerialization['foodCategory'] as String),
      ),
      foodType: _iorawfoy.FoodType.fromJson(
        (jsonSerialization['foodType'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      donorOrganizationName:
          jsonSerialization['donorOrganizationName'] as String,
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
      preparationAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['preparationAt'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      pickupInstructions: jsonSerialization['pickupInstructions'] as String?,
      recoveryCaseId: jsonSerialization['recoveryCaseId'] as int?,
      decisions: _ilycpngl.Protocol()
          .deserialize<List<_itl2sdj4.FoodRecoveryAdminDecisionView>>(
            jsonSerialization['decisions'],
          ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int reportId;

  int recipientFoodRequestId;

  int donationId;

  String donationName;

  _izqg14q3.FoodCategory foodCategory;

  _iorawfoy.FoodType foodType;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String donorOrganizationName;

  String recipientName;

  String recipientOrganizationName;

  _i0uh972n.FoodRejectionReason reason;

  String description;

  String? photoReference;

  _ipyi3fh0.FoodRejectionReportStatus status;

  DateTime preparationAt;

  DateTime expiresAt;

  String pickupAddress;

  String? pickupInstructions;

  int? recoveryCaseId;

  List<_itl2sdj4.FoodRecoveryAdminDecisionView> decisions;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryAdminReportView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryAdminReportView copyWith({
    int? reportId,
    int? recipientFoodRequestId,
    int? donationId,
    String? donationName,
    _izqg14q3.FoodCategory? foodCategory,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? donorOrganizationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    String? photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    String? pickupInstructions,
    int? recoveryCaseId,
    List<_itl2sdj4.FoodRecoveryAdminDecisionView>? decisions,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryAdminReportView',
      'reportId': reportId,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationId': donationId,
      'donationName': donationName,
      'foodCategory': foodCategory.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'donorOrganizationName': donorOrganizationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      'decisions': decisions.toJson(valueToJson: (v) => v.toJson()),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryAdminReportView',
      'reportId': reportId,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationId': donationId,
      'donationName': donationName,
      'foodCategory': foodCategory.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'donorOrganizationName': donorOrganizationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      'decisions': decisions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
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

class _FoodRecoveryAdminReportViewImpl extends FoodRecoveryAdminReportView {
  _FoodRecoveryAdminReportViewImpl({
    required int reportId,
    required int recipientFoodRequestId,
    required int donationId,
    required String donationName,
    required _izqg14q3.FoodCategory foodCategory,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required String donorOrganizationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    required _ipyi3fh0.FoodRejectionReportStatus status,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    int? recoveryCaseId,
    required List<_itl2sdj4.FoodRecoveryAdminDecisionView> decisions,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         reportId: reportId,
         recipientFoodRequestId: recipientFoodRequestId,
         donationId: donationId,
         donationName: donationName,
         foodCategory: foodCategory,
         foodType: foodType,
         quantity: quantity,
         quantityUnit: quantityUnit,
         donorOrganizationName: donorOrganizationName,
         recipientName: recipientName,
         recipientOrganizationName: recipientOrganizationName,
         reason: reason,
         description: description,
         photoReference: photoReference,
         status: status,
         preparationAt: preparationAt,
         expiresAt: expiresAt,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         recoveryCaseId: recoveryCaseId,
         decisions: decisions,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryAdminReportView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryAdminReportView copyWith({
    int? reportId,
    int? recipientFoodRequestId,
    int? donationId,
    String? donationName,
    _izqg14q3.FoodCategory? foodCategory,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? donorOrganizationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    Object? photoReference = _Undefined,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    Object? pickupInstructions = _Undefined,
    Object? recoveryCaseId = _Undefined,
    List<_itl2sdj4.FoodRecoveryAdminDecisionView>? decisions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryAdminReportView(
      reportId: reportId ?? this.reportId,
      recipientFoodRequestId:
          recipientFoodRequestId ?? this.recipientFoodRequestId,
      donationId: donationId ?? this.donationId,
      donationName: donationName ?? this.donationName,
      foodCategory: foodCategory ?? this.foodCategory,
      foodType: foodType ?? this.foodType,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      donorOrganizationName:
          donorOrganizationName ?? this.donorOrganizationName,
      recipientName: recipientName ?? this.recipientName,
      recipientOrganizationName:
          recipientOrganizationName ?? this.recipientOrganizationName,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      photoReference: photoReference is String?
          ? photoReference
          : this.photoReference,
      status: status ?? this.status,
      preparationAt: preparationAt ?? this.preparationAt,
      expiresAt: expiresAt ?? this.expiresAt,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      recoveryCaseId: recoveryCaseId is int?
          ? recoveryCaseId
          : this.recoveryCaseId,
      decisions:
          decisions ?? this.decisions.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
