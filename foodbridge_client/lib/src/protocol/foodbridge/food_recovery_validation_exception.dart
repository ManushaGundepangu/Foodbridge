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

abstract class FoodRecoveryValidationException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  FoodRecoveryValidationException._({required this.message});

  factory FoodRecoveryValidationException({required String message}) =
      _FoodRecoveryValidationExceptionImpl;

  factory FoodRecoveryValidationException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryValidationException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [FoodRecoveryValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryValidationException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryValidationException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryValidationException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'FoodRecoveryValidationException(message: $message)';
  }
}

class _FoodRecoveryValidationExceptionImpl
    extends FoodRecoveryValidationException {
  _FoodRecoveryValidationExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [FoodRecoveryValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryValidationException copyWith({String? message}) {
    return FoodRecoveryValidationException(message: message ?? this.message);
  }
}
