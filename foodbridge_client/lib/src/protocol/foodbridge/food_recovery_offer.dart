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
import '../foodbridge/food_recovery_offer_status.dart' as _i1dhnaw0;

abstract class FoodRecoveryOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryOffer._({
    this.id,
    required this.recoveryCaseId,
    required this.partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    this.response,
    DateTime? offeredAt,
    this.respondedAt,
    this.collectedAt,
    this.collectionNotes,
    this.completedAt,
    DateTime? updatedAt,
  }) : status = status ?? _i1dhnaw0.FoodRecoveryOfferStatus.offered,
       offeredAt = offeredAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRecoveryOffer({
    int? id,
    required int recoveryCaseId,
    required int partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
    DateTime? completedAt,
    DateTime? updatedAt,
  }) = _FoodRecoveryOfferImpl;

  factory FoodRecoveryOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRecoveryOffer(
      id: jsonSerialization['id'] as int?,
      recoveryCaseId: jsonSerialization['recoveryCaseId'] as int,
      partnerId: jsonSerialization['partnerId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _i1dhnaw0.FoodRecoveryOfferStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      response: jsonSerialization['response'] as String?,
      offeredAt: jsonSerialization['offeredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['offeredAt']),
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
      collectionNotes: jsonSerialization['collectionNotes'] as String?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int recoveryCaseId;

  int partnerId;

  _i1dhnaw0.FoodRecoveryOfferStatus status;

  String? response;

  DateTime offeredAt;

  DateTime? respondedAt;

  DateTime? collectedAt;

  String? collectionNotes;

  DateTime? completedAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [FoodRecoveryOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryOffer copyWith({
    int? id,
    int? recoveryCaseId,
    int? partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    String? collectionNotes,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryOffer',
      if (id != null) 'id': id,
      'recoveryCaseId': recoveryCaseId,
      'partnerId': partnerId,
      'status': status.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryOffer',
      if (id != null) 'id': id,
      'recoveryCaseId': recoveryCaseId,
      'partnerId': partnerId,
      'status': status.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryOfferImpl extends FoodRecoveryOffer {
  _FoodRecoveryOfferImpl({
    int? id,
    required int recoveryCaseId,
    required int partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
    DateTime? completedAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         recoveryCaseId: recoveryCaseId,
         partnerId: partnerId,
         status: status,
         response: response,
         offeredAt: offeredAt,
         respondedAt: respondedAt,
         collectedAt: collectedAt,
         collectionNotes: collectionNotes,
         completedAt: completedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryOffer copyWith({
    Object? id = _Undefined,
    int? recoveryCaseId,
    int? partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    Object? response = _Undefined,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    Object? collectionNotes = _Undefined,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return FoodRecoveryOffer(
      id: id is int? ? id : this.id,
      recoveryCaseId: recoveryCaseId ?? this.recoveryCaseId,
      partnerId: partnerId ?? this.partnerId,
      status: status ?? this.status,
      response: response is String? ? response : this.response,
      offeredAt: offeredAt ?? this.offeredAt,
      respondedAt: respondedAt is _isc.UndefinedSentinel
          ? this.respondedAt
          : respondedAt,
      collectedAt: collectedAt is _isc.UndefinedSentinel
          ? this.collectedAt
          : collectedAt,
      collectionNotes: collectionNotes is String?
          ? collectionNotes
          : this.collectionNotes,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
