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
import '../foodbridge/foodbridge_account_role.dart' as _itufab05;
import '../foodbridge/foodbridge_organization_type.dart' as _i3qst4gk;

abstract class FoodBridgeNgoReviewItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeNgoReviewItem._({
    required this.profileId,
    required this.applicantName,
    this.email,
    required this.accountRole,
    required this.organizationType,
    required this.organizationName,
    required this.city,
    required this.state,
    required this.createdAt,
  });

  factory FoodBridgeNgoReviewItem({
    required int profileId,
    required String applicantName,
    String? email,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String organizationName,
    required String city,
    required String state,
    required DateTime createdAt,
  }) = _FoodBridgeNgoReviewItemImpl;

  factory FoodBridgeNgoReviewItem.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeNgoReviewItem(
      profileId: jsonSerialization['profileId'] as int,
      applicantName: jsonSerialization['applicantName'] as String,
      email: jsonSerialization['email'] as String?,
      accountRole: _itufab05.FoodBridgeAccountRole.fromJson(
        (jsonSerialization['accountRole'] as String),
      ),
      organizationType: _i3qst4gk.FoodBridgeOrganizationType.fromJson(
        (jsonSerialization['organizationType'] as String),
      ),
      organizationName: jsonSerialization['organizationName'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int profileId;

  String applicantName;

  String? email;

  _itufab05.FoodBridgeAccountRole accountRole;

  _i3qst4gk.FoodBridgeOrganizationType organizationType;

  String organizationName;

  String city;

  String state;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodBridgeNgoReviewItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeNgoReviewItem copyWith({
    int? profileId,
    String? applicantName,
    String? email,
    _itufab05.FoodBridgeAccountRole? accountRole,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? organizationName,
    String? city,
    String? state,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeNgoReviewItem',
      'profileId': profileId,
      'applicantName': applicantName,
      if (email != null) 'email': email,
      'accountRole': accountRole.toJson(),
      'organizationType': organizationType.toJson(),
      'organizationName': organizationName,
      'city': city,
      'state': state,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeNgoReviewItem',
      'profileId': profileId,
      'applicantName': applicantName,
      if (email != null) 'email': email,
      'accountRole': accountRole.toJson(),
      'organizationType': organizationType.toJson(),
      'organizationName': organizationName,
      'city': city,
      'state': state,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodBridgeNgoReviewItemImpl extends FoodBridgeNgoReviewItem {
  _FoodBridgeNgoReviewItemImpl({
    required int profileId,
    required String applicantName,
    String? email,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String organizationName,
    required String city,
    required String state,
    required DateTime createdAt,
  }) : super._(
         profileId: profileId,
         applicantName: applicantName,
         email: email,
         accountRole: accountRole,
         organizationType: organizationType,
         organizationName: organizationName,
         city: city,
         state: state,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodBridgeNgoReviewItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeNgoReviewItem copyWith({
    int? profileId,
    String? applicantName,
    Object? email = _Undefined,
    _itufab05.FoodBridgeAccountRole? accountRole,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? organizationName,
    String? city,
    String? state,
    DateTime? createdAt,
  }) {
    return FoodBridgeNgoReviewItem(
      profileId: profileId ?? this.profileId,
      applicantName: applicantName ?? this.applicantName,
      email: email is String? ? email : this.email,
      accountRole: accountRole ?? this.accountRole,
      organizationType: organizationType ?? this.organizationType,
      organizationName: organizationName ?? this.organizationName,
      city: city ?? this.city,
      state: state ?? this.state,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
