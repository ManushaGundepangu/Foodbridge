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
import '../foodbridge/recipient_food_request_status.dart' as _i5rmzehs;

abstract class RecipientFoodRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecipientFoodRequest._({
    this.id,
    required this.donationId,
    required this.requestedQuantity,
    required this.quantityUnit,
    this.message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i5rmzehs.RecipientFoodRequestStatus.pending,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RecipientFoodRequest({
    int? id,
    required int donationId,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RecipientFoodRequestImpl;

  factory RecipientFoodRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecipientFoodRequest(
      id: jsonSerialization['id'] as int?,
      donationId: jsonSerialization['donationId'] as int,
      requestedQuantity: (jsonSerialization['requestedQuantity'] as num)
          .toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i5rmzehs.RecipientFoodRequestStatus.fromJson(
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

  int donationId;

  double requestedQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String? message;

  _i5rmzehs.RecipientFoodRequestStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RecipientFoodRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecipientFoodRequest copyWith({
    int? id,
    int? donationId,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecipientFoodRequest',
      if (id != null) 'id': id,
      'donationId': donationId,
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecipientFoodRequest',
      if (id != null) 'id': id,
      'donationId': donationId,
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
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

class _RecipientFoodRequestImpl extends RecipientFoodRequest {
  _RecipientFoodRequestImpl({
    int? id,
    required int donationId,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         donationId: donationId,
         requestedQuantity: requestedQuantity,
         quantityUnit: quantityUnit,
         message: message,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RecipientFoodRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecipientFoodRequest copyWith({
    Object? id = _Undefined,
    int? donationId,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? message = _Undefined,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RecipientFoodRequest(
      id: id is int? ? id : this.id,
      donationId: donationId ?? this.donationId,
      requestedQuantity: requestedQuantity ?? this.requestedQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
