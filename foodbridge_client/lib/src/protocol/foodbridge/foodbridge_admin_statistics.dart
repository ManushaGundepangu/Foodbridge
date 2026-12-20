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

abstract class FoodBridgeAdminStatistics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeAdminStatistics._({
    required this.totalAccounts,
    required this.donorAccounts,
    required this.recipientAccounts,
    required this.totalDonations,
    required this.availableDonations,
    required this.pendingRequests,
    required this.approvedRequests,
    required this.deliveredDonations,
  });

  factory FoodBridgeAdminStatistics({
    required int totalAccounts,
    required int donorAccounts,
    required int recipientAccounts,
    required int totalDonations,
    required int availableDonations,
    required int pendingRequests,
    required int approvedRequests,
    required int deliveredDonations,
  }) = _FoodBridgeAdminStatisticsImpl;

  factory FoodBridgeAdminStatistics.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeAdminStatistics(
      totalAccounts: jsonSerialization['totalAccounts'] as int,
      donorAccounts: jsonSerialization['donorAccounts'] as int,
      recipientAccounts: jsonSerialization['recipientAccounts'] as int,
      totalDonations: jsonSerialization['totalDonations'] as int,
      availableDonations: jsonSerialization['availableDonations'] as int,
      pendingRequests: jsonSerialization['pendingRequests'] as int,
      approvedRequests: jsonSerialization['approvedRequests'] as int,
      deliveredDonations: jsonSerialization['deliveredDonations'] as int,
    );
  }

  int totalAccounts;

  int donorAccounts;

  int recipientAccounts;

  int totalDonations;

  int availableDonations;

  int pendingRequests;

  int approvedRequests;

  int deliveredDonations;

  /// Returns a shallow copy of this [FoodBridgeAdminStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeAdminStatistics copyWith({
    int? totalAccounts,
    int? donorAccounts,
    int? recipientAccounts,
    int? totalDonations,
    int? availableDonations,
    int? pendingRequests,
    int? approvedRequests,
    int? deliveredDonations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeAdminStatistics',
      'totalAccounts': totalAccounts,
      'donorAccounts': donorAccounts,
      'recipientAccounts': recipientAccounts,
      'totalDonations': totalDonations,
      'availableDonations': availableDonations,
      'pendingRequests': pendingRequests,
      'approvedRequests': approvedRequests,
      'deliveredDonations': deliveredDonations,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeAdminStatistics',
      'totalAccounts': totalAccounts,
      'donorAccounts': donorAccounts,
      'recipientAccounts': recipientAccounts,
      'totalDonations': totalDonations,
      'availableDonations': availableDonations,
      'pendingRequests': pendingRequests,
      'approvedRequests': approvedRequests,
      'deliveredDonations': deliveredDonations,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FoodBridgeAdminStatisticsImpl extends FoodBridgeAdminStatistics {
  _FoodBridgeAdminStatisticsImpl({
    required int totalAccounts,
    required int donorAccounts,
    required int recipientAccounts,
    required int totalDonations,
    required int availableDonations,
    required int pendingRequests,
    required int approvedRequests,
    required int deliveredDonations,
  }) : super._(
         totalAccounts: totalAccounts,
         donorAccounts: donorAccounts,
         recipientAccounts: recipientAccounts,
         totalDonations: totalDonations,
         availableDonations: availableDonations,
         pendingRequests: pendingRequests,
         approvedRequests: approvedRequests,
         deliveredDonations: deliveredDonations,
       );

  /// Returns a shallow copy of this [FoodBridgeAdminStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeAdminStatistics copyWith({
    int? totalAccounts,
    int? donorAccounts,
    int? recipientAccounts,
    int? totalDonations,
    int? availableDonations,
    int? pendingRequests,
    int? approvedRequests,
    int? deliveredDonations,
  }) {
    return FoodBridgeAdminStatistics(
      totalAccounts: totalAccounts ?? this.totalAccounts,
      donorAccounts: donorAccounts ?? this.donorAccounts,
      recipientAccounts: recipientAccounts ?? this.recipientAccounts,
      totalDonations: totalDonations ?? this.totalDonations,
      availableDonations: availableDonations ?? this.availableDonations,
      pendingRequests: pendingRequests ?? this.pendingRequests,
      approvedRequests: approvedRequests ?? this.approvedRequests,
      deliveredDonations: deliveredDonations ?? this.deliveredDonations,
    );
  }
}
