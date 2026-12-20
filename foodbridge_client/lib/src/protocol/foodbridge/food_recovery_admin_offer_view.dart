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
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_offer_status.dart' as _i1dhnaw0;
import '../foodbridge/food_recovery_partner_category.dart' as _i2javfk6;

abstract class FoodRecoveryAdminOfferView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FoodRecoveryAdminOfferView._({
    required this.offerId,
    required this.partnerId,
    required this.partnerOrganizationName,
    required this.category,
    required this.status,
    required this.quantity,
    required this.quantityUnit,
    this.response,
    required this.offeredAt,
    this.respondedAt,
    this.collectedAt,
    this.collectionNotes,
    this.completedAt,
  });

  factory FoodRecoveryAdminOfferView({
    required int offerId,
    required int partnerId,
    required String partnerOrganizationName,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    required _i1dhnaw0.FoodRecoveryOfferStatus status,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? response,
    required DateTime offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
    DateTime? completedAt,
  }) = _FoodRecoveryAdminOfferViewImpl;

  factory FoodRecoveryAdminOfferView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryAdminOfferView(
      offerId: jsonSerialization['offerId'] as int,
      partnerId: jsonSerialization['partnerId'] as int,
      partnerOrganizationName:
          jsonSerialization['partnerOrganizationName'] as String,
      category: _i2javfk6.FoodRecoveryPartnerCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      status: _i1dhnaw0.FoodRecoveryOfferStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      response: jsonSerialization['response'] as String?,
      offeredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['offeredAt'],
      ),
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
    );
  }

  int offerId;

  int partnerId;

  String partnerOrganizationName;

  _i2javfk6.FoodRecoveryPartnerCategory category;

  _i1dhnaw0.FoodRecoveryOfferStatus status;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String? response;

  DateTime offeredAt;

  DateTime? respondedAt;

  DateTime? collectedAt;

  String? collectionNotes;

  DateTime? completedAt;

  /// Returns a shallow copy of this [FoodRecoveryAdminOfferView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FoodRecoveryAdminOfferView copyWith({
    int? offerId,
    int? partnerId,
    String? partnerOrganizationName,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    String? collectionNotes,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryAdminOfferView',
      'offerId': offerId,
      'partnerId': partnerId,
      'partnerOrganizationName': partnerOrganizationName,
      'category': category.toJson(),
      'status': status.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryAdminOfferView',
      'offerId': offerId,
      'partnerId': partnerId,
      'partnerOrganizationName': partnerOrganizationName,
      'category': category.toJson(),
      'status': status.toJson(),
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      if (response != null) 'response': response,
      'offeredAt': offeredAt.toJson(),
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
      if (collectionNotes != null) 'collectionNotes': collectionNotes,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryAdminOfferViewImpl extends FoodRecoveryAdminOfferView {
  _FoodRecoveryAdminOfferViewImpl({
    required int offerId,
    required int partnerId,
    required String partnerOrganizationName,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    required _i1dhnaw0.FoodRecoveryOfferStatus status,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? response,
    required DateTime offeredAt,
    DateTime? respondedAt,
    DateTime? collectedAt,
    String? collectionNotes,
    DateTime? completedAt,
  }) : super._(
         offerId: offerId,
         partnerId: partnerId,
         partnerOrganizationName: partnerOrganizationName,
         category: category,
         status: status,
         quantity: quantity,
         quantityUnit: quantityUnit,
         response: response,
         offeredAt: offeredAt,
         respondedAt: respondedAt,
         collectedAt: collectedAt,
         collectionNotes: collectionNotes,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryAdminOfferView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FoodRecoveryAdminOfferView copyWith({
    int? offerId,
    int? partnerId,
    String? partnerOrganizationName,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? response = _Undefined,
    DateTime? offeredAt,
    DateTime? respondedAt = const _isc.$UndefinedDateTime(),
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
    Object? collectionNotes = _Undefined,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return FoodRecoveryAdminOfferView(
      offerId: offerId ?? this.offerId,
      partnerId: partnerId ?? this.partnerId,
      partnerOrganizationName:
          partnerOrganizationName ?? this.partnerOrganizationName,
      category: category ?? this.category,
      status: status ?? this.status,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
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
    );
  }
}
