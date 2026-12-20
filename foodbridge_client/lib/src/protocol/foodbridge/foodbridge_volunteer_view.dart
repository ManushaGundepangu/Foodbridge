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

abstract class FoodBridgeVolunteerView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeVolunteerView._({
    required this.profileId,
    required this.fullName,
  });

  factory FoodBridgeVolunteerView({
    required int profileId,
    required String fullName,
  }) = _FoodBridgeVolunteerViewImpl;

  factory FoodBridgeVolunteerView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeVolunteerView(
      profileId: jsonSerialization['profileId'] as int,
      fullName: jsonSerialization['fullName'] as String,
    );
  }

  int profileId;

  String fullName;

  /// Returns a shallow copy of this [FoodBridgeVolunteerView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeVolunteerView copyWith({
    int? profileId,
    String? fullName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeVolunteerView',
      'profileId': profileId,
      'fullName': fullName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeVolunteerView',
      'profileId': profileId,
      'fullName': fullName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FoodBridgeVolunteerViewImpl extends FoodBridgeVolunteerView {
  _FoodBridgeVolunteerViewImpl({
    required int profileId,
    required String fullName,
  }) : super._(
         profileId: profileId,
         fullName: fullName,
       );

  /// Returns a shallow copy of this [FoodBridgeVolunteerView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeVolunteerView copyWith({
    int? profileId,
    String? fullName,
  }) {
    return FoodBridgeVolunteerView(
      profileId: profileId ?? this.profileId,
      fullName: fullName ?? this.fullName,
    );
  }
}
