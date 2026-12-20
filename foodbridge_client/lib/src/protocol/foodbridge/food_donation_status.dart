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

enum FoodDonationStatus implements _isc.SerializableModel {
  available,
  reserved,
  pickedUp,
  delivered,
  cancelled,
  expired;

  static FoodDonationStatus fromJson(String name) {
    switch (name) {
      case 'available':
        return FoodDonationStatus.available;
      case 'reserved':
        return FoodDonationStatus.reserved;
      case 'pickedUp':
        return FoodDonationStatus.pickedUp;
      case 'delivered':
        return FoodDonationStatus.delivered;
      case 'cancelled':
        return FoodDonationStatus.cancelled;
      case 'expired':
        return FoodDonationStatus.expired;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "FoodDonationStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
