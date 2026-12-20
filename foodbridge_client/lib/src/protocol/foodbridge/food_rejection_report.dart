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
import '../foodbridge/food_rejection_reason.dart' as _i0uh972n;
import '../foodbridge/food_rejection_report_status.dart' as _ipyi3fh0;

abstract class FoodRejectionReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRejectionReport._({
    this.id,
    required this.recipientFoodRequestId,
    required this.donationId,
    required this.reason,
    required this.description,
    this.photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _ipyi3fh0.FoodRejectionReportStatus.pending,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRejectionReport({
    int? id,
    required int recipientFoodRequestId,
    required int donationId,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodRejectionReportImpl;

  factory FoodRejectionReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRejectionReport(
      id: jsonSerialization['id'] as int?,
      recipientFoodRequestId:
          jsonSerialization['recipientFoodRequestId'] as int,
      donationId: jsonSerialization['donationId'] as int,
      reason: _i0uh972n.FoodRejectionReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      description: jsonSerialization['description'] as String,
      photoReference: jsonSerialization['photoReference'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ipyi3fh0.FoodRejectionReportStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int recipientFoodRequestId;

  int donationId;

  _i0uh972n.FoodRejectionReason reason;

  String description;

  String? photoReference;

  _ipyi3fh0.FoodRejectionReportStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRejectionReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRejectionReport copyWith({
    int? id,
    int? recipientFoodRequestId,
    int? donationId,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    String? photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRejectionReport',
      if (id != null) 'id': id,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationId': donationId,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRejectionReport',
      if (id != null) 'id': id,
      'recipientFoodRequestId': recipientFoodRequestId,
      'donationId': donationId,
      'reason': reason.toJson(),
      'description': description,
      if (photoReference != null) 'photoReference': photoReference,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRejectionReportImpl extends FoodRejectionReport {
  _FoodRejectionReportImpl({
    int? id,
    required int recipientFoodRequestId,
    required int donationId,
    required _i0uh972n.FoodRejectionReason reason,
    required String description,
    String? photoReference,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         recipientFoodRequestId: recipientFoodRequestId,
         donationId: donationId,
         reason: reason,
         description: description,
         photoReference: photoReference,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRejectionReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRejectionReport copyWith({
    Object? id = _Undefined,
    int? recipientFoodRequestId,
    int? donationId,
    _i0uh972n.FoodRejectionReason? reason,
    String? description,
    Object? photoReference = _Undefined,
    _ipyi3fh0.FoodRejectionReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRejectionReport(
      id: id is int? ? id : this.id,
      recipientFoodRequestId:
          recipientFoodRequestId ?? this.recipientFoodRequestId,
      donationId: donationId ?? this.donationId,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      photoReference: photoReference is String?
          ? photoReference
          : this.photoReference,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
