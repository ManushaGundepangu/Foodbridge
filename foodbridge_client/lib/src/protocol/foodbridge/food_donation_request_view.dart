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
import '../foodbridge/foodbridge_organization_type.dart' as _i3qst4gk;
import '../foodbridge/recipient_food_request_status.dart' as _i5rmzehs;

abstract class FoodDonationRequestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodDonationRequestView._({
    required this.requestId,
    required this.donationId,
    required this.donationName,
    required this.recipientName,
    required this.recipientOrganizationName,
    required this.recipientOrganizationType,
    required this.requestedQuantity,
    required this.quantityUnit,
    this.message,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.assignedVolunteerProfileId,
    this.assignedVolunteerName,
  });

  factory FoodDonationRequestView({
    required int requestId,
    required int donationId,
    required String donationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i3qst4gk.FoodBridgeOrganizationType recipientOrganizationType,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    required _i5rmzehs.RecipientFoodRequestStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? assignedVolunteerProfileId,
    String? assignedVolunteerName,
  }) = _FoodDonationRequestViewImpl;

  factory FoodDonationRequestView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodDonationRequestView(
      requestId: jsonSerialization['requestId'] as int,
      donationId: jsonSerialization['donationId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      recipientName: jsonSerialization['recipientName'] as String,
      recipientOrganizationName:
          jsonSerialization['recipientOrganizationName'] as String,
      recipientOrganizationType: _i3qst4gk.FoodBridgeOrganizationType.fromJson(
        (jsonSerialization['recipientOrganizationType'] as String),
      ),
      requestedQuantity: (jsonSerialization['requestedQuantity'] as num)
          .toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      message: jsonSerialization['message'] as String?,
      status: _i5rmzehs.RecipientFoodRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      assignedVolunteerProfileId:
          jsonSerialization['assignedVolunteerProfileId'] as int?,
      assignedVolunteerName:
          jsonSerialization['assignedVolunteerName'] as String?,
    );
  }

  int requestId;

  int donationId;

  String donationName;

  String recipientName;

  String recipientOrganizationName;

  _i3qst4gk.FoodBridgeOrganizationType recipientOrganizationType;

  double requestedQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String? message;

  _i5rmzehs.RecipientFoodRequestStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  int? assignedVolunteerProfileId;

  String? assignedVolunteerName;

  /// Returns a shallow copy of this [FoodDonationRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodDonationRequestView copyWith({
    int? requestId,
    int? donationId,
    String? donationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i3qst4gk.FoodBridgeOrganizationType? recipientOrganizationType,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? assignedVolunteerProfileId,
    String? assignedVolunteerName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodDonationRequestView',
      'requestId': requestId,
      'donationId': donationId,
      'donationName': donationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'recipientOrganizationType': recipientOrganizationType.toJson(),
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (assignedVolunteerProfileId != null)
        'assignedVolunteerProfileId': assignedVolunteerProfileId,
      if (assignedVolunteerName != null)
        'assignedVolunteerName': assignedVolunteerName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodDonationRequestView',
      'requestId': requestId,
      'donationId': donationId,
      'donationName': donationName,
      'recipientName': recipientName,
      'recipientOrganizationName': recipientOrganizationName,
      'recipientOrganizationType': recipientOrganizationType.toJson(),
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (assignedVolunteerProfileId != null)
        'assignedVolunteerProfileId': assignedVolunteerProfileId,
      if (assignedVolunteerName != null)
        'assignedVolunteerName': assignedVolunteerName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodDonationRequestViewImpl extends FoodDonationRequestView {
  _FoodDonationRequestViewImpl({
    required int requestId,
    required int donationId,
    required String donationName,
    required String recipientName,
    required String recipientOrganizationName,
    required _i3qst4gk.FoodBridgeOrganizationType recipientOrganizationType,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    required _i5rmzehs.RecipientFoodRequestStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? assignedVolunteerProfileId,
    String? assignedVolunteerName,
  }) : super._(
         requestId: requestId,
         donationId: donationId,
         donationName: donationName,
         recipientName: recipientName,
         recipientOrganizationName: recipientOrganizationName,
         recipientOrganizationType: recipientOrganizationType,
         requestedQuantity: requestedQuantity,
         quantityUnit: quantityUnit,
         message: message,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
         assignedVolunteerProfileId: assignedVolunteerProfileId,
         assignedVolunteerName: assignedVolunteerName,
       );

  /// Returns a shallow copy of this [FoodDonationRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodDonationRequestView copyWith({
    int? requestId,
    int? donationId,
    String? donationName,
    String? recipientName,
    String? recipientOrganizationName,
    _i3qst4gk.FoodBridgeOrganizationType? recipientOrganizationType,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? message = _Undefined,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? assignedVolunteerProfileId = _Undefined,
    Object? assignedVolunteerName = _Undefined,
  }) {
    return FoodDonationRequestView(
      requestId: requestId ?? this.requestId,
      donationId: donationId ?? this.donationId,
      donationName: donationName ?? this.donationName,
      recipientName: recipientName ?? this.recipientName,
      recipientOrganizationName:
          recipientOrganizationName ?? this.recipientOrganizationName,
      recipientOrganizationType:
          recipientOrganizationType ?? this.recipientOrganizationType,
      requestedQuantity: requestedQuantity ?? this.requestedQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      assignedVolunteerProfileId: assignedVolunteerProfileId is int?
          ? assignedVolunteerProfileId
          : this.assignedVolunteerProfileId,
      assignedVolunteerName: assignedVolunteerName is String?
          ? assignedVolunteerName
          : this.assignedVolunteerName,
    );
  }
}
