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
import '../foodbridge/foodbridge_organization_type.dart' as _i3qst4gk;

abstract class FoodDonationListing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodDonationListing._({
    required this.donationId,
    required this.foodName,
    this.description,
    required this.category,
    required this.foodType,
    required this.quantity,
    required this.quantityUnit,
    this.peopleServed,
    required this.preparationAt,
    required this.expiresAt,
    required this.pickupAddress,
    this.pickupInstructions,
    required this.donorOrganizationName,
    required this.donorOrganizationType,
    required this.createdAt,
  });

  factory FoodDonationListing({
    required int donationId,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required String donorOrganizationName,
    required _i3qst4gk.FoodBridgeOrganizationType donorOrganizationType,
    required DateTime createdAt,
  }) = _FoodDonationListingImpl;

  factory FoodDonationListing.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodDonationListing(
      donationId: jsonSerialization['donationId'] as int,
      foodName: jsonSerialization['foodName'] as String,
      description: jsonSerialization['description'] as String?,
      category: _izqg14q3.FoodCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      foodType: _iorawfoy.FoodType.fromJson(
        (jsonSerialization['foodType'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      peopleServed: jsonSerialization['peopleServed'] as int?,
      preparationAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['preparationAt'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      pickupInstructions: jsonSerialization['pickupInstructions'] as String?,
      donorOrganizationName:
          jsonSerialization['donorOrganizationName'] as String,
      donorOrganizationType: _i3qst4gk.FoodBridgeOrganizationType.fromJson(
        (jsonSerialization['donorOrganizationType'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int donationId;

  String foodName;

  String? description;

  _izqg14q3.FoodCategory category;

  _iorawfoy.FoodType foodType;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  int? peopleServed;

  DateTime preparationAt;

  DateTime expiresAt;

  String pickupAddress;

  String? pickupInstructions;

  String donorOrganizationName;

  _i3qst4gk.FoodBridgeOrganizationType donorOrganizationType;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodDonationListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodDonationListing copyWith({
    int? donationId,
    String? foodName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    int? peopleServed,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    String? pickupInstructions,
    String? donorOrganizationName,
    _i3qst4gk.FoodBridgeOrganizationType? donorOrganizationType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodDonationListing',
      'donationId': donationId,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'donorOrganizationName': donorOrganizationName,
      'donorOrganizationType': donorOrganizationType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodDonationListing',
      'donationId': donationId,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'donorOrganizationName': donorOrganizationName,
      'donorOrganizationType': donorOrganizationType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodDonationListingImpl extends FoodDonationListing {
  _FoodDonationListingImpl({
    required int donationId,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required String donorOrganizationName,
    required _i3qst4gk.FoodBridgeOrganizationType donorOrganizationType,
    required DateTime createdAt,
  }) : super._(
         donationId: donationId,
         foodName: foodName,
         description: description,
         category: category,
         foodType: foodType,
         quantity: quantity,
         quantityUnit: quantityUnit,
         peopleServed: peopleServed,
         preparationAt: preparationAt,
         expiresAt: expiresAt,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         donorOrganizationName: donorOrganizationName,
         donorOrganizationType: donorOrganizationType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodDonationListing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodDonationListing copyWith({
    int? donationId,
    String? foodName,
    Object? description = _Undefined,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? peopleServed = _Undefined,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    Object? pickupInstructions = _Undefined,
    String? donorOrganizationName,
    _i3qst4gk.FoodBridgeOrganizationType? donorOrganizationType,
    DateTime? createdAt,
  }) {
    return FoodDonationListing(
      donationId: donationId ?? this.donationId,
      foodName: foodName ?? this.foodName,
      description: description is String? ? description : this.description,
      category: category ?? this.category,
      foodType: foodType ?? this.foodType,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      peopleServed: peopleServed is int? ? peopleServed : this.peopleServed,
      preparationAt: preparationAt ?? this.preparationAt,
      expiresAt: expiresAt ?? this.expiresAt,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      donorOrganizationName:
          donorOrganizationName ?? this.donorOrganizationName,
      donorOrganizationType:
          donorOrganizationType ?? this.donorOrganizationType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
