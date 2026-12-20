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

abstract class FoodDonationValidationException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  FoodDonationValidationException._({required this.message});

  factory FoodDonationValidationException({required String message}) =
      _FoodDonationValidationExceptionImpl;

  factory FoodDonationValidationException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodDonationValidationException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [FoodDonationValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodDonationValidationException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodDonationValidationException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodDonationValidationException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'FoodDonationValidationException(message: $message)';
  }
}

class _FoodDonationValidationExceptionImpl
    extends FoodDonationValidationException {
  _FoodDonationValidationExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [FoodDonationValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodDonationValidationException copyWith({String? message}) {
    return FoodDonationValidationException(message: message ?? this.message);
  }
}
