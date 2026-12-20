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
import '../foodbridge/food_donation_status.dart' as _is7o5my4;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_type.dart' as _iorawfoy;

abstract class FoodDonation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodDonation._({
    this.id,
    required this.foodName,
    this.description,
    required this.category,
    required this.foodType,
    required this.quantity,
    double? remainingQuantity,
    required this.quantityUnit,
    this.peopleServed,
    required this.preparationAt,
    required this.expiresAt,
    required this.pickupAddress,
    this.pickupInstructions,
    required this.safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : remainingQuantity = remainingQuantity ?? 0.0,
       status = status ?? _is7o5my4.FoodDonationStatus.available,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodDonation({
    int? id,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    double? remainingQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required bool safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodDonationImpl;

  factory FoodDonation.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodDonation(
      id: jsonSerialization['id'] as int?,
      foodName: jsonSerialization['foodName'] as String,
      description: jsonSerialization['description'] as String?,
      category: _izqg14q3.FoodCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      foodType: _iorawfoy.FoodType.fromJson(
        (jsonSerialization['foodType'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      remainingQuantity: (jsonSerialization['remainingQuantity'] as num?)
          ?.toDouble(),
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
      safetyDeclarationAccepted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['safetyDeclarationAccepted'],
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _is7o5my4.FoodDonationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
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

  String foodName;

  String? description;

  _izqg14q3.FoodCategory category;

  _iorawfoy.FoodType foodType;

  double quantity;

  double remainingQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  int? peopleServed;

  DateTime preparationAt;

  DateTime expiresAt;

  String pickupAddress;

  String? pickupInstructions;

  bool safetyDeclarationAccepted;

  _is7o5my4.FoodDonationStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodDonation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodDonation copyWith({
    int? id,
    String? foodName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    double? remainingQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    int? peopleServed,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    String? pickupInstructions,
    bool? safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodDonation',
      if (id != null) 'id': id,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'remainingQuantity': remainingQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodDonation',
      if (id != null) 'id': id,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'remainingQuantity': remainingQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
      'status': status.toJson(),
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

class _FoodDonationImpl extends FoodDonation {
  _FoodDonationImpl({
    int? id,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    double? remainingQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required bool safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         foodName: foodName,
         description: description,
         category: category,
         foodType: foodType,
         quantity: quantity,
         remainingQuantity: remainingQuantity,
         quantityUnit: quantityUnit,
         peopleServed: peopleServed,
         preparationAt: preparationAt,
         expiresAt: expiresAt,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         safetyDeclarationAccepted: safetyDeclarationAccepted,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodDonation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodDonation copyWith({
    Object? id = _Undefined,
    String? foodName,
    Object? description = _Undefined,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    double? remainingQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? peopleServed = _Undefined,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    Object? pickupInstructions = _Undefined,
    bool? safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodDonation(
      id: id is int? ? id : this.id,
      foodName: foodName ?? this.foodName,
      description: description is String? ? description : this.description,
      category: category ?? this.category,
      foodType: foodType ?? this.foodType,
      quantity: quantity ?? this.quantity,
      remainingQuantity: remainingQuantity ?? this.remainingQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      peopleServed: peopleServed is int? ? peopleServed : this.peopleServed,
      preparationAt: preparationAt ?? this.preparationAt,
      expiresAt: expiresAt ?? this.expiresAt,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      safetyDeclarationAccepted:
          safetyDeclarationAccepted ?? this.safetyDeclarationAccepted,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
