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

enum FoodRecoveryAdminAction implements _isc.SerializableModel {
  partnerRegistered,
  partnerVerified,
  partnerSuspended,
  reportReviewed,
  reportDismissed,
  offersSent,
  finalOutcomeRecorded;

  static FoodRecoveryAdminAction fromJson(String name) {
    switch (name) {
      case 'partnerRegistered':
        return FoodRecoveryAdminAction.partnerRegistered;
      case 'partnerVerified':
        return FoodRecoveryAdminAction.partnerVerified;
      case 'partnerSuspended':
        return FoodRecoveryAdminAction.partnerSuspended;
      case 'reportReviewed':
        return FoodRecoveryAdminAction.reportReviewed;
      case 'reportDismissed':
        return FoodRecoveryAdminAction.reportDismissed;
      case 'offersSent':
        return FoodRecoveryAdminAction.offersSent;
      case 'finalOutcomeRecorded':
        return FoodRecoveryAdminAction.finalOutcomeRecorded;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "FoodRecoveryAdminAction"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
