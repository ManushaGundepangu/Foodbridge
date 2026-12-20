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

abstract class FoodBridgeImpactStatistics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeImpactStatistics._({
    required this.totalDonations,
    required this.availableDonations,
    required this.deliveredDonations,
  });

  factory FoodBridgeImpactStatistics({
    required int totalDonations,
    required int availableDonations,
    required int deliveredDonations,
  }) = _FoodBridgeImpactStatisticsImpl;

  factory FoodBridgeImpactStatistics.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeImpactStatistics(
      totalDonations: jsonSerialization['totalDonations'] as int,
      availableDonations: jsonSerialization['availableDonations'] as int,
      deliveredDonations: jsonSerialization['deliveredDonations'] as int,
    );
  }

  int totalDonations;

  int availableDonations;

  int deliveredDonations;

  /// Returns a shallow copy of this [FoodBridgeImpactStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeImpactStatistics copyWith({
    int? totalDonations,
    int? availableDonations,
    int? deliveredDonations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeImpactStatistics',
      'totalDonations': totalDonations,
      'availableDonations': availableDonations,
      'deliveredDonations': deliveredDonations,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeImpactStatistics',
      'totalDonations': totalDonations,
      'availableDonations': availableDonations,
      'deliveredDonations': deliveredDonations,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FoodBridgeImpactStatisticsImpl extends FoodBridgeImpactStatistics {
  _FoodBridgeImpactStatisticsImpl({
    required int totalDonations,
    required int availableDonations,
    required int deliveredDonations,
  }) : super._(
         totalDonations: totalDonations,
         availableDonations: availableDonations,
         deliveredDonations: deliveredDonations,
       );

  /// Returns a shallow copy of this [FoodBridgeImpactStatistics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeImpactStatistics copyWith({
    int? totalDonations,
    int? availableDonations,
    int? deliveredDonations,
  }) {
    return FoodBridgeImpactStatistics(
      totalDonations: totalDonations ?? this.totalDonations,
      availableDonations: availableDonations ?? this.availableDonations,
      deliveredDonations: deliveredDonations ?? this.deliveredDonations,
    );
  }
}
