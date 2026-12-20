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
import '../foodbridge/food_type.dart' as _iorawfoy;
import '../foodbridge/recipient_food_request_status.dart' as _i5rmzehs;

abstract class VolunteerDeliveryRequestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VolunteerDeliveryRequestView._({
    required this.requestId,
    required this.donationName,
    this.description,
    this.category,
    this.foodType,
    this.requestedQuantity,
    this.quantityUnit,
    this.pickupAddress,
    this.pickupInstructions,
    required this.recipientName,
    this.recipientPhoneNumber,
    required this.deliveryAddress,
    required this.status,
  });

  factory VolunteerDeliveryRequestView({
    required int requestId,
    required String donationName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? pickupAddress,
    String? pickupInstructions,
    required String recipientName,
    String? recipientPhoneNumber,
    required String deliveryAddress,
    required _i5rmzehs.RecipientFoodRequestStatus status,
  }) = _VolunteerDeliveryRequestViewImpl;

  factory VolunteerDeliveryRequestView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VolunteerDeliveryRequestView(
      requestId: jsonSerialization['requestId'] as int,
      donationName: jsonSerialization['donationName'] as String,
      description: jsonSerialization['description'] as String?,
      category: jsonSerialization['category'] == null
          ? null
          : _izqg14q3.FoodCategory.fromJson(
              (jsonSerialization['category'] as String),
            ),
      foodType: jsonSerialization['foodType'] == null
          ? null
          : _iorawfoy.FoodType.fromJson(
              (jsonSerialization['foodType'] as String),
            ),
      requestedQuantity: (jsonSerialization['requestedQuantity'] as num?)
          ?.toDouble(),
      quantityUnit: jsonSerialization['quantityUnit'] == null
          ? null
          : _i267hhdk.FoodQuantityUnit.fromJson(
              (jsonSerialization['quantityUnit'] as String),
            ),
      pickupAddress: jsonSerialization['pickupAddress'] as String?,
      pickupInstructions: jsonSerialization['pickupInstructions'] as String?,
      recipientName: jsonSerialization['recipientName'] as String,
      recipientPhoneNumber:
          jsonSerialization['recipientPhoneNumber'] as String?,
      deliveryAddress: jsonSerialization['deliveryAddress'] as String,
      status: _i5rmzehs.RecipientFoodRequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  int requestId;

  String donationName;

  String? description;

  _izqg14q3.FoodCategory? category;

  _iorawfoy.FoodType? foodType;

  double? requestedQuantity;

  _i267hhdk.FoodQuantityUnit? quantityUnit;

  String? pickupAddress;

  String? pickupInstructions;

  String recipientName;

  String? recipientPhoneNumber;

  String deliveryAddress;

  _i5rmzehs.RecipientFoodRequestStatus status;

  /// Returns a shallow copy of this [VolunteerDeliveryRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VolunteerDeliveryRequestView copyWith({
    int? requestId,
    String? donationName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? pickupAddress,
    String? pickupInstructions,
    String? recipientName,
    String? recipientPhoneNumber,
    String? deliveryAddress,
    _i5rmzehs.RecipientFoodRequestStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VolunteerDeliveryRequestView',
      'requestId': requestId,
      'donationName': donationName,
      if (description != null) 'description': description,
      if (category != null) 'category': category?.toJson(),
      if (foodType != null) 'foodType': foodType?.toJson(),
      if (requestedQuantity != null) 'requestedQuantity': requestedQuantity,
      if (quantityUnit != null) 'quantityUnit': quantityUnit?.toJson(),
      if (pickupAddress != null) 'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'recipientName': recipientName,
      if (recipientPhoneNumber != null)
        'recipientPhoneNumber': recipientPhoneNumber,
      'deliveryAddress': deliveryAddress,
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VolunteerDeliveryRequestView',
      'requestId': requestId,
      'donationName': donationName,
      if (description != null) 'description': description,
      if (category != null) 'category': category?.toJson(),
      if (foodType != null) 'foodType': foodType?.toJson(),
      if (requestedQuantity != null) 'requestedQuantity': requestedQuantity,
      if (quantityUnit != null) 'quantityUnit': quantityUnit?.toJson(),
      if (pickupAddress != null) 'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'recipientName': recipientName,
      if (recipientPhoneNumber != null)
        'recipientPhoneNumber': recipientPhoneNumber,
      'deliveryAddress': deliveryAddress,
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VolunteerDeliveryRequestViewImpl extends VolunteerDeliveryRequestView {
  _VolunteerDeliveryRequestViewImpl({
    required int requestId,
    required String donationName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? pickupAddress,
    String? pickupInstructions,
    required String recipientName,
    String? recipientPhoneNumber,
    required String deliveryAddress,
    required _i5rmzehs.RecipientFoodRequestStatus status,
  }) : super._(
         requestId: requestId,
         donationName: donationName,
         description: description,
         category: category,
         foodType: foodType,
         requestedQuantity: requestedQuantity,
         quantityUnit: quantityUnit,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         recipientName: recipientName,
         recipientPhoneNumber: recipientPhoneNumber,
         deliveryAddress: deliveryAddress,
         status: status,
       );

  /// Returns a shallow copy of this [VolunteerDeliveryRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VolunteerDeliveryRequestView copyWith({
    int? requestId,
    String? donationName,
    Object? description = _Undefined,
    Object? category = _Undefined,
    Object? foodType = _Undefined,
    Object? requestedQuantity = _Undefined,
    Object? quantityUnit = _Undefined,
    Object? pickupAddress = _Undefined,
    Object? pickupInstructions = _Undefined,
    String? recipientName,
    Object? recipientPhoneNumber = _Undefined,
    String? deliveryAddress,
    _i5rmzehs.RecipientFoodRequestStatus? status,
  }) {
    return VolunteerDeliveryRequestView(
      requestId: requestId ?? this.requestId,
      donationName: donationName ?? this.donationName,
      description: description is String? ? description : this.description,
      category: category is _izqg14q3.FoodCategory? ? category : this.category,
      foodType: foodType is _iorawfoy.FoodType? ? foodType : this.foodType,
      requestedQuantity: requestedQuantity is double?
          ? requestedQuantity
          : this.requestedQuantity,
      quantityUnit: quantityUnit is _i267hhdk.FoodQuantityUnit?
          ? quantityUnit
          : this.quantityUnit,
      pickupAddress: pickupAddress is String?
          ? pickupAddress
          : this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      recipientName: recipientName ?? this.recipientName,
      recipientPhoneNumber: recipientPhoneNumber is String?
          ? recipientPhoneNumber
          : this.recipientPhoneNumber,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      status: status ?? this.status,
    );
  }
}
