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

enum FoodBridgeUserRole implements _isc.SerializableModel {
  donor,
  recipient,
  volunteer,
  admin,
  partner;

  static FoodBridgeUserRole fromJson(String name) {
    switch (name) {
      case 'donor':
        return FoodBridgeUserRole.donor;
      case 'recipient':
        return FoodBridgeUserRole.recipient;
      case 'volunteer':
        return FoodBridgeUserRole.volunteer;
      case 'admin':
        return FoodBridgeUserRole.admin;
      case 'partner':
        return FoodBridgeUserRole.partner;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "FoodBridgeUserRole"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
