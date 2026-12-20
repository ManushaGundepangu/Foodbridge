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

abstract class FoodRecoveryPartnerView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryPartnerView._({
    required this.partnerId,
    required this.organizationName,
    this.email,
    required this.category,
    required this.isVerified,
    required this.isActive,
    required this.createdAt,
  });

  factory FoodRecoveryPartnerView({
    required int partnerId,
    required String organizationName,
    String? email,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    required bool isVerified,
    required bool isActive,
    required DateTime createdAt,
  }) = _FoodRecoveryPartnerViewImpl;

  factory FoodRecoveryPartnerView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryPartnerView(
      partnerId: jsonSerialization['partnerId'] as int,
      organizationName: jsonSerialization['organizationName'] as String,
      email: jsonSerialization['email'] as String?,
      category: _i2javfk6.FoodRecoveryPartnerCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      isVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isVerified'],
      ),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int partnerId;

  String organizationName;

  String? email;

  _i2javfk6.FoodRecoveryPartnerCategory category;

  bool isVerified;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodRecoveryPartnerView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryPartnerView copyWith({
    int? partnerId,
    String? organizationName,
    String? email,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryPartnerView',
      'partnerId': partnerId,
      'organizationName': organizationName,
      if (email != null) 'email': email,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryPartnerView',
      'partnerId': partnerId,
      'organizationName': organizationName,
      if (email != null) 'email': email,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryPartnerViewImpl extends FoodRecoveryPartnerView {
  _FoodRecoveryPartnerViewImpl({
    required int partnerId,
    required String organizationName,
    String? email,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    required bool isVerified,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         partnerId: partnerId,
         organizationName: organizationName,
         email: email,
         category: category,
         isVerified: isVerified,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryPartnerView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryPartnerView copyWith({
    int? partnerId,
    String? organizationName,
    Object? email = _Undefined,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return FoodRecoveryPartnerView(
      partnerId: partnerId ?? this.partnerId,
      organizationName: organizationName ?? this.organizationName,
      email: email is String? ? email : this.email,
      category: category ?? this.category,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
