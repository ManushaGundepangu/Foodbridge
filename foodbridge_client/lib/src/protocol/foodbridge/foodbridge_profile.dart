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
import '../foodbridge/ngo_verification_status.dart' as _iiq7bg0a;

abstract class FoodBridgeProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeProfile._({
    this.id,
    required this.fullName,
    this.email,
    required this.phoneNumber,
    required this.accountRole,
    required this.organizationName,
    required this.organizationType,
    required this.address,
    required this.city,
    required this.state,
    required this.postalCode,
    bool? shareLocationForMatching,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) : shareLocationForMatching = shareLocationForMatching ?? false,
       ngoVerificationStatus =
           ngoVerificationStatus ??
           _iiq7bg0a.NgoVerificationStatus.notApplicable,
       createdAt = createdAt ?? DateTime.now();

  factory FoodBridgeProfile({
    int? id,
    required String fullName,
    String? email,
    required String phoneNumber,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required String organizationName,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) = _FoodBridgeProfileImpl;

  factory FoodBridgeProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodBridgeProfile(
      id: jsonSerialization['id'] as int?,
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String?,
      phoneNumber: jsonSerialization['phoneNumber'] as String,
      accountRole: _itufab05.FoodBridgeAccountRole.fromJson(
        (jsonSerialization['accountRole'] as String),
      ),
      organizationName: jsonSerialization['organizationName'] as String,
      organizationType: _i3qst4gk.FoodBridgeOrganizationType.fromJson(
        (jsonSerialization['organizationType'] as String),
      ),
      address: jsonSerialization['address'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      postalCode: jsonSerialization['postalCode'] as String,
      shareLocationForMatching:
          jsonSerialization['shareLocationForMatching'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['shareLocationForMatching'],
            ),
      ngoVerificationStatus: jsonSerialization['ngoVerificationStatus'] == null
          ? null
          : _iiq7bg0a.NgoVerificationStatus.fromJson(
              (jsonSerialization['ngoVerificationStatus'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String fullName;

  String? email;

  String phoneNumber;

  _itufab05.FoodBridgeAccountRole accountRole;

  String organizationName;

  _i3qst4gk.FoodBridgeOrganizationType organizationType;

  String address;

  String city;

  String state;

  String postalCode;

  bool shareLocationForMatching;

  _iiq7bg0a.NgoVerificationStatus ngoVerificationStatus;

  DateTime createdAt;

  /// Returns a shallow copy of this [FoodBridgeProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeProfile copyWith({
    int? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    _itufab05.FoodBridgeAccountRole? accountRole,
    String? organizationName,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    bool? shareLocationForMatching,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeProfile',
      if (id != null) 'id': id,
      'fullName': fullName,
      if (email != null) 'email': email,
      'phoneNumber': phoneNumber,
      'accountRole': accountRole.toJson(),
      'organizationName': organizationName,
      'organizationType': organizationType.toJson(),
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'shareLocationForMatching': shareLocationForMatching,
      'ngoVerificationStatus': ngoVerificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeProfile',
      if (id != null) 'id': id,
      'fullName': fullName,
      if (email != null) 'email': email,
      'phoneNumber': phoneNumber,
      'accountRole': accountRole.toJson(),
      'organizationName': organizationName,
      'organizationType': organizationType.toJson(),
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'shareLocationForMatching': shareLocationForMatching,
      'ngoVerificationStatus': ngoVerificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodBridgeProfileImpl extends FoodBridgeProfile {
  _FoodBridgeProfileImpl({
    int? id,
    required String fullName,
    String? email,
    required String phoneNumber,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required String organizationName,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) : super._(
         id: id,
         fullName: fullName,
         email: email,
         phoneNumber: phoneNumber,
         accountRole: accountRole,
         organizationName: organizationName,
         organizationType: organizationType,
         address: address,
         city: city,
         state: state,
         postalCode: postalCode,
         shareLocationForMatching: shareLocationForMatching,
         ngoVerificationStatus: ngoVerificationStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodBridgeProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeProfile copyWith({
    Object? id = _Undefined,
    String? fullName,
    Object? email = _Undefined,
    String? phoneNumber,
    _itufab05.FoodBridgeAccountRole? accountRole,
    String? organizationName,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    bool? shareLocationForMatching,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) {
    return FoodBridgeProfile(
      id: id is int? ? id : this.id,
      fullName: fullName ?? this.fullName,
      email: email is String? ? email : this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      accountRole: accountRole ?? this.accountRole,
      organizationName: organizationName ?? this.organizationName,
      organizationType: organizationType ?? this.organizationType,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      shareLocationForMatching:
          shareLocationForMatching ?? this.shareLocationForMatching,
      ngoVerificationStatus:
          ngoVerificationStatus ?? this.ngoVerificationStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
