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

abstract class FoodBridgeDeliveryNotification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodBridgeDeliveryNotification._({
    required this.title,
    required this.message,
    required this.requestId,
  });

  factory FoodBridgeDeliveryNotification({
    required String title,
    required String message,
    required int requestId,
  }) = _FoodBridgeDeliveryNotificationImpl;

  factory FoodBridgeDeliveryNotification.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodBridgeDeliveryNotification(
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      requestId: jsonSerialization['requestId'] as int,
    );
  }

  String title;

  String message;

  int requestId;

  /// Returns a shallow copy of this [FoodBridgeDeliveryNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodBridgeDeliveryNotification copyWith({
    String? title,
    String? message,
    int? requestId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeDeliveryNotification',
      'title': title,
      'message': message,
      'requestId': requestId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeDeliveryNotification',
      'title': title,
      'message': message,
      'requestId': requestId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FoodBridgeDeliveryNotificationImpl
    extends FoodBridgeDeliveryNotification {
  _FoodBridgeDeliveryNotificationImpl({
    required String title,
    required String message,
    required int requestId,
  }) : super._(
         title: title,
         message: message,
         requestId: requestId,
       );

  /// Returns a shallow copy of this [FoodBridgeDeliveryNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodBridgeDeliveryNotification copyWith({
    String? title,
    String? message,
    int? requestId,
  }) {
    return FoodBridgeDeliveryNotification(
      title: title ?? this.title,
      message: message ?? this.message,
      requestId: requestId ?? this.requestId,
    );
  }
}
