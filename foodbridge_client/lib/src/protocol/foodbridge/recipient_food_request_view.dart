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
import '../foodbridge/food_donation_status.dart' as _is7o5my4;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/recipient_food_request_status.dart' as _i5rmzehs;

abstract class RecipientFoodRequestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecipientFoodRequestView._({
    required this.requestId,
    required this.donationId,
    required this.donationName,
    required this.donationExpiresAt,
    required this.requestedQuantity,
    required this.quantityUnit,
    this.message,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    _is7o5my4.FoodDonationStatus? donationStatus,
    this.deliveryOtp,
  }) : donationStatus =
           donationStatus ?? _is7o5my4.FoodDonationStatus.available;

  factory RecipientFoodRequestView({
    required int requestId,
    required int donationId,
    required String donationName,
    required DateTime donationExpiresAt,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    required _i5rmzehs.RecipientFoodRequestStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    _is7o5my4.FoodDonationStatus? donationStatus,
    String? deliveryOtp,
  }) = _RecipientFoodRequestViewImpl;

  factory RecipientFoodRequestView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecipientFoodRequestView(
      requestId: jsonSerialization['requestId'] as int,
      donationId: jsonSerialization['donationId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      donationExpiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['donationExpiresAt'],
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
      donationStatus: jsonSerialization['donationStatus'] == null
          ? null
          : _is7o5my4.FoodDonationStatus.fromJson(
              (jsonSerialization['donationStatus'] as String),
            ),
      deliveryOtp: jsonSerialization['deliveryOtp'] as String?,
    );
  }

  int requestId;

  int donationId;

  String donationName;

  DateTime donationExpiresAt;

  double requestedQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String? message;

  _i5rmzehs.RecipientFoodRequestStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  _is7o5my4.FoodDonationStatus donationStatus;

  String? deliveryOtp;

  /// Returns a shallow copy of this [RecipientFoodRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecipientFoodRequestView copyWith({
    int? requestId,
    int? donationId,
    String? donationName,
    DateTime? donationExpiresAt,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    _is7o5my4.FoodDonationStatus? donationStatus,
    String? deliveryOtp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecipientFoodRequestView',
      'requestId': requestId,
      'donationId': donationId,
      'donationName': donationName,
      'donationExpiresAt': donationExpiresAt.toJson(),
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'donationStatus': donationStatus.toJson(),
      if (deliveryOtp != null) 'deliveryOtp': deliveryOtp,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecipientFoodRequestView',
      'requestId': requestId,
      'donationId': donationId,
      'donationName': donationName,
      'donationExpiresAt': donationExpiresAt.toJson(),
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'donationStatus': donationStatus.toJson(),
      if (deliveryOtp != null) 'deliveryOtp': deliveryOtp,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecipientFoodRequestViewImpl extends RecipientFoodRequestView {
  _RecipientFoodRequestViewImpl({
    required int requestId,
    required int donationId,
    required String donationName,
    required DateTime donationExpiresAt,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    required _i5rmzehs.RecipientFoodRequestStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
    _is7o5my4.FoodDonationStatus? donationStatus,
    String? deliveryOtp,
  }) : super._(
         requestId: requestId,
         donationId: donationId,
         donationName: donationName,
         donationExpiresAt: donationExpiresAt,
         requestedQuantity: requestedQuantity,
         quantityUnit: quantityUnit,
         message: message,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
         donationStatus: donationStatus,
         deliveryOtp: deliveryOtp,
       );

  /// Returns a shallow copy of this [RecipientFoodRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecipientFoodRequestView copyWith({
    int? requestId,
    int? donationId,
    String? donationName,
    DateTime? donationExpiresAt,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? message = _Undefined,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    _is7o5my4.FoodDonationStatus? donationStatus,
    Object? deliveryOtp = _Undefined,
  }) {
    return RecipientFoodRequestView(
      requestId: requestId ?? this.requestId,
      donationId: donationId ?? this.donationId,
      donationName: donationName ?? this.donationName,
      donationExpiresAt: donationExpiresAt ?? this.donationExpiresAt,
      requestedQuantity: requestedQuantity ?? this.requestedQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      donationStatus: donationStatus ?? this.donationStatus,
      deliveryOtp: deliveryOtp is String? ? deliveryOtp : this.deliveryOtp,
    );
  }
}
