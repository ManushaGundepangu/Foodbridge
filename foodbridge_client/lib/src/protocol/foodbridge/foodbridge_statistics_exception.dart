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

abstract class FoodBridgeStatisticsException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  FoodBridgeStatisticsException._({required this.message});

  factory FoodBridgeStatisticsException({required String message}) =
      _FoodBridgeStatisticsExceptionImpl;

  factory FoodBridgeStatisticsException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeStatisticsException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [FoodBridgeStatisticsException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeStatisticsException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeStatisticsException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeStatisticsException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'FoodBridgeStatisticsException(message: $message)';
  }
}

class _FoodBridgeStatisticsExceptionImpl extends FoodBridgeStatisticsException {
  _FoodBridgeStatisticsExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [FoodBridgeStatisticsException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeStatisticsException copyWith({String? message}) {
    return FoodBridgeStatisticsException(message: message ?? this.message);
  }
}
