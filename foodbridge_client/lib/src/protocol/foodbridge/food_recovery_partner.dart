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
import '../foodbridge/food_recovery_partner_category.dart' as _i2javfk6;

abstract class FoodRecoveryPartner
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryPartner._({
    this.id,
    required this.category,
    bool? isVerified,
    bool? isActive,
    this.verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isVerified = isVerified ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRecoveryPartner({
    int? id,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    bool? isVerified,
    bool? isActive,
    DateTime? verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodRecoveryPartnerImpl;

  factory FoodRecoveryPartner.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRecoveryPartner(
      id: jsonSerialization['id'] as int?,
      category: _i2javfk6.FoodRecoveryPartnerCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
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

  _i2javfk6.FoodRecoveryPartnerCategory category;

  bool isVerified;

  bool isActive;

  DateTime? verifiedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryPartner]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryPartner copyWith({
    int? id,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryPartner',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryPartner',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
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

class _FoodRecoveryPartnerImpl extends FoodRecoveryPartner {
  _FoodRecoveryPartnerImpl({
    int? id,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    bool? isVerified,
    bool? isActive,
    DateTime? verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         category: category,
         isVerified: isVerified,
         isActive: isActive,
         verifiedAt: verifiedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryPartner]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryPartner copyWith({
    Object? id = _Undefined,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryPartner(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
