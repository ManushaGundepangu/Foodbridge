/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:foodbridge_server/src/generated/protocol.dart' as _isdjga2w;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import '../foodbridge/foodbridge_account_role.dart' as _itufab05;
import '../foodbridge/foodbridge_location_precision.dart' as _i3e5mtf6;
import '../foodbridge/foodbridge_location_source.dart' as _ieb6zfks;
import '../foodbridge/foodbridge_organization_type.dart' as _i3qst4gk;
import '../foodbridge/ngo_verification_status.dart' as _iiq7bg0a;

abstract class FoodBridgeProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodBridgeProfile._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.fullName,
    this.email,
    required this.phoneNumber,
    required this.accountRole,
    required this.organizationName,
    required this.organizationType,
    required this.address,
    required this.city,
    required this.state,
    required this.postalCode,
    bool? shareLocationForMatching,
    this.locationLatitude,
    this.locationLongitude,
    this.locationSource,
    this.locationPrecision,
    this.locationUpdatedAt,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) : shareLocationForMatching = shareLocationForMatching ?? false,
       ngoVerificationStatus =
           ngoVerificationStatus ??
           _iiq7bg0a.NgoVerificationStatus.notApplicable,
       createdAt = createdAt ?? DateTime.now();

  factory FoodBridgeProfile({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    String? email,
    required String phoneNumber,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required String organizationName,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    double? locationLatitude,
    double? locationLongitude,
    _ieb6zfks.FoodBridgeLocationSource? locationSource,
    _i3e5mtf6.FoodBridgeLocationPrecision? locationPrecision,
    DateTime? locationUpdatedAt,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) = _FoodBridgeProfileImpl;

  factory FoodBridgeProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodBridgeProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _isdjga2w.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String?,
      phoneNumber: jsonSerialization['phoneNumber'] as String,
      accountRole: _itufab05.FoodBridgeAccountRole.fromJson(
        (jsonSerialization['accountRole'] as String),
      ),
      organizationName: jsonSerialization['organizationName'] as String,
      organizationType: _i3qst4gk.FoodBridgeOrganizationType.fromJson(
        (jsonSerialization['organizationType'] as String),
      ),
      address: jsonSerialization['address'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      postalCode: jsonSerialization['postalCode'] as String,
      shareLocationForMatching:
          jsonSerialization['shareLocationForMatching'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['shareLocationForMatching'],
            ),
      locationLatitude: (jsonSerialization['locationLatitude'] as num?)
          ?.toDouble(),
      locationLongitude: (jsonSerialization['locationLongitude'] as num?)
          ?.toDouble(),
      locationSource: jsonSerialization['locationSource'] == null
          ? null
          : _ieb6zfks.FoodBridgeLocationSource.fromJson(
              (jsonSerialization['locationSource'] as String),
            ),
      locationPrecision: jsonSerialization['locationPrecision'] == null
          ? null
          : _i3e5mtf6.FoodBridgeLocationPrecision.fromJson(
              (jsonSerialization['locationPrecision'] as String),
            ),
      locationUpdatedAt: jsonSerialization['locationUpdatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['locationUpdatedAt'],
            ),
      ngoVerificationStatus: jsonSerialization['ngoVerificationStatus'] == null
          ? null
          : _iiq7bg0a.NgoVerificationStatus.fromJson(
              (jsonSerialization['ngoVerificationStatus'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = FoodBridgeProfileTable();

  static const db = FoodBridgeProfileRepository._();

  @override
  int? id;

  _is.UuidValue? authUserId;

  /// The authentication user this FoodBridge profile belongs to.
  _iacs.AuthUser? authUser;

  String fullName;

  String? email;

  String phoneNumber;

  _itufab05.FoodBridgeAccountRole accountRole;

  String organizationName;

  _i3qst4gk.FoodBridgeOrganizationType organizationType;

  String address;

  String city;

  String state;

  String postalCode;

  bool shareLocationForMatching;

  /// Exact coordinates and geocoding metadata are available to server code only.
  double? locationLatitude;

  double? locationLongitude;

  _ieb6zfks.FoodBridgeLocationSource? locationSource;

  _i3e5mtf6.FoodBridgeLocationPrecision? locationPrecision;

  DateTime? locationUpdatedAt;

  _iiq7bg0a.NgoVerificationStatus ngoVerificationStatus;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodBridgeProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodBridgeProfile copyWith({
    int? id,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedFoodBridgeProfile$authUser(),
    String? fullName,
    String? email,
    String? phoneNumber,
    _itufab05.FoodBridgeAccountRole? accountRole,
    String? organizationName,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    bool? shareLocationForMatching,
    double? locationLatitude,
    double? locationLongitude,
    _ieb6zfks.FoodBridgeLocationSource? locationSource,
    _i3e5mtf6.FoodBridgeLocationPrecision? locationPrecision,
    DateTime? locationUpdatedAt = const _is.$UndefinedDateTime(),
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodBridgeProfile',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      if (email != null) 'email': email,
      'phoneNumber': phoneNumber,
      'accountRole': accountRole.toJson(),
      'organizationName': organizationName,
      'organizationType': organizationType.toJson(),
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'shareLocationForMatching': shareLocationForMatching,
      if (locationLatitude != null) 'locationLatitude': locationLatitude,
      if (locationLongitude != null) 'locationLongitude': locationLongitude,
      if (locationSource != null) 'locationSource': locationSource?.toJson(),
      if (locationPrecision != null)
        'locationPrecision': locationPrecision?.toJson(),
      if (locationUpdatedAt != null)
        'locationUpdatedAt': locationUpdatedAt?.toJson(),
      'ngoVerificationStatus': ngoVerificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodBridgeProfile',
      if (id != null) 'id': id,
      'fullName': fullName,
      if (email != null) 'email': email,
      'phoneNumber': phoneNumber,
      'accountRole': accountRole.toJson(),
      'organizationName': organizationName,
      'organizationType': organizationType.toJson(),
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'shareLocationForMatching': shareLocationForMatching,
      'ngoVerificationStatus': ngoVerificationStatus.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static FoodBridgeProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return FoodBridgeProfileInclude._(authUser: authUser);
  }

  static FoodBridgeProfileIncludeList includeList({
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    FoodBridgeProfileInclude? include,
  }) {
    return FoodBridgeProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedFoodBridgeProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedFoodBridgeProfile$authUser();
}

class _FoodBridgeProfileImpl extends FoodBridgeProfile {
  _FoodBridgeProfileImpl({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    String? email,
    required String phoneNumber,
    required _itufab05.FoodBridgeAccountRole accountRole,
    required String organizationName,
    required _i3qst4gk.FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    double? locationLatitude,
    double? locationLongitude,
    _ieb6zfks.FoodBridgeLocationSource? locationSource,
    _i3e5mtf6.FoodBridgeLocationPrecision? locationPrecision,
    DateTime? locationUpdatedAt,
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         email: email,
         phoneNumber: phoneNumber,
         accountRole: accountRole,
         organizationName: organizationName,
         organizationType: organizationType,
         address: address,
         city: city,
         state: state,
         postalCode: postalCode,
         shareLocationForMatching: shareLocationForMatching,
         locationLatitude: locationLatitude,
         locationLongitude: locationLongitude,
         locationSource: locationSource,
         locationPrecision: locationPrecision,
         locationUpdatedAt: locationUpdatedAt,
         ngoVerificationStatus: ngoVerificationStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodBridgeProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodBridgeProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedFoodBridgeProfile$authUser(),
    String? fullName,
    Object? email = _Undefined,
    String? phoneNumber,
    _itufab05.FoodBridgeAccountRole? accountRole,
    String? organizationName,
    _i3qst4gk.FoodBridgeOrganizationType? organizationType,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    bool? shareLocationForMatching,
    Object? locationLatitude = _Undefined,
    Object? locationLongitude = _Undefined,
    Object? locationSource = _Undefined,
    Object? locationPrecision = _Undefined,
    DateTime? locationUpdatedAt = const _is.$UndefinedDateTime(),
    _iiq7bg0a.NgoVerificationStatus? ngoVerificationStatus,
    DateTime? createdAt,
  }) {
    return FoodBridgeProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      email: email is String? ? email : this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      accountRole: accountRole ?? this.accountRole,
      organizationName: organizationName ?? this.organizationName,
      organizationType: organizationType ?? this.organizationType,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      shareLocationForMatching:
          shareLocationForMatching ?? this.shareLocationForMatching,
      locationLatitude: locationLatitude is double?
          ? locationLatitude
          : this.locationLatitude,
      locationLongitude: locationLongitude is double?
          ? locationLongitude
          : this.locationLongitude,
      locationSource: locationSource is _ieb6zfks.FoodBridgeLocationSource?
          ? locationSource
          : this.locationSource,
      locationPrecision:
          locationPrecision is _i3e5mtf6.FoodBridgeLocationPrecision?
          ? locationPrecision
          : this.locationPrecision,
      locationUpdatedAt: locationUpdatedAt is _is.UndefinedSentinel
          ? this.locationUpdatedAt
          : locationUpdatedAt,
      ngoVerificationStatus:
          ngoVerificationStatus ?? this.ngoVerificationStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FoodBridgeProfileUpdateTable
    extends _is.UpdateTable<FoodBridgeProfileTable> {
  FoodBridgeProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phoneNumber(String value) => _is.ColumnValue(
    table.phoneNumber,
    value,
  );

  _is.ColumnValue<
    _itufab05.FoodBridgeAccountRole,
    _itufab05.FoodBridgeAccountRole
  >
  accountRole(_itufab05.FoodBridgeAccountRole value) => _is.ColumnValue(
    table.accountRole,
    value,
  );

  _is.ColumnValue<String, String> organizationName(String value) =>
      _is.ColumnValue(
        table.organizationName,
        value,
      );

  _is.ColumnValue<
    _i3qst4gk.FoodBridgeOrganizationType,
    _i3qst4gk.FoodBridgeOrganizationType
  >
  organizationType(_i3qst4gk.FoodBridgeOrganizationType value) =>
      _is.ColumnValue(
        table.organizationType,
        value,
      );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<String, String> state(String value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<String, String> postalCode(String value) => _is.ColumnValue(
    table.postalCode,
    value,
  );

  _is.ColumnValue<bool, bool> shareLocationForMatching(bool value) =>
      _is.ColumnValue(
        table.shareLocationForMatching,
        value,
      );

  _is.ColumnValue<double, double> locationLatitude(double? value) =>
      _is.ColumnValue(
        table.locationLatitude,
        value,
      );

  _is.ColumnValue<double, double> locationLongitude(double? value) =>
      _is.ColumnValue(
        table.locationLongitude,
        value,
      );

  _is.ColumnValue<
    _ieb6zfks.FoodBridgeLocationSource,
    _ieb6zfks.FoodBridgeLocationSource
  >
  locationSource(_ieb6zfks.FoodBridgeLocationSource? value) => _is.ColumnValue(
    table.locationSource,
    value,
  );

  _is.ColumnValue<
    _i3e5mtf6.FoodBridgeLocationPrecision,
    _i3e5mtf6.FoodBridgeLocationPrecision
  >
  locationPrecision(_i3e5mtf6.FoodBridgeLocationPrecision? value) =>
      _is.ColumnValue(
        table.locationPrecision,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> locationUpdatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.locationUpdatedAt,
        value,
      );

  _is.ColumnValue<
    _iiq7bg0a.NgoVerificationStatus,
    _iiq7bg0a.NgoVerificationStatus
  >
  ngoVerificationStatus(_iiq7bg0a.NgoVerificationStatus value) =>
      _is.ColumnValue(
        table.ngoVerificationStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class FoodBridgeProfileTable extends _is.Table<int?> {
  FoodBridgeProfileTable({super.tableRelation})
    : super(tableName: 'foodbridge_profile') {
    updateTable = FoodBridgeProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phoneNumber = _is.ColumnString(
      'phoneNumber',
      this,
    );
    accountRole = _is.ColumnEnum(
      'accountRole',
      this,
      _is.EnumSerialization.byName,
    );
    organizationName = _is.ColumnString(
      'organizationName',
      this,
    );
    organizationType = _is.ColumnEnum(
      'organizationType',
      this,
      _is.EnumSerialization.byName,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    state = _is.ColumnString(
      'state',
      this,
    );
    postalCode = _is.ColumnString(
      'postalCode',
      this,
    );
    shareLocationForMatching = _is.ColumnBool(
      'shareLocationForMatching',
      this,
      hasDefault: true,
    );
    locationLatitude = _is.ColumnDouble(
      'locationLatitude',
      this,
    );
    locationLongitude = _is.ColumnDouble(
      'locationLongitude',
      this,
    );
    locationSource = _is.ColumnEnum(
      'locationSource',
      this,
      _is.EnumSerialization.byName,
    );
    locationPrecision = _is.ColumnEnum(
      'locationPrecision',
      this,
      _is.EnumSerialization.byName,
    );
    locationUpdatedAt = _is.ColumnDateTime(
      'locationUpdatedAt',
      this,
    );
    ngoVerificationStatus = _is.ColumnEnum(
      'ngoVerificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final FoodBridgeProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// The authentication user this FoodBridge profile belongs to.
  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fullName;

  late final _is.ColumnString email;

  late final _is.ColumnString phoneNumber;

  late final _is.ColumnEnum<_itufab05.FoodBridgeAccountRole> accountRole;

  late final _is.ColumnString organizationName;

  late final _is.ColumnEnum<_i3qst4gk.FoodBridgeOrganizationType>
  organizationType;

  late final _is.ColumnString address;

  late final _is.ColumnString city;

  late final _is.ColumnString state;

  late final _is.ColumnString postalCode;

  late final _is.ColumnBool shareLocationForMatching;

  /// Exact coordinates and geocoding metadata are available to server code only.
  late final _is.ColumnDouble locationLatitude;

  late final _is.ColumnDouble locationLongitude;

  late final _is.ColumnEnum<_ieb6zfks.FoodBridgeLocationSource> locationSource;

  late final _is.ColumnEnum<_i3e5mtf6.FoodBridgeLocationPrecision>
  locationPrecision;

  late final _is.ColumnDateTime locationUpdatedAt;

  late final _is.ColumnEnum<_iiq7bg0a.NgoVerificationStatus>
  ngoVerificationStatus;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: FoodBridgeProfile.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    email,
    phoneNumber,
    accountRole,
    organizationName,
    organizationType,
    address,
    city,
    state,
    postalCode,
    shareLocationForMatching,
    locationLatitude,
    locationLongitude,
    locationSource,
    locationPrecision,
    locationUpdatedAt,
    ngoVerificationStatus,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class FoodBridgeProfileInclude extends _is.IncludeObject {
  FoodBridgeProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => FoodBridgeProfile.t;
}

class FoodBridgeProfileIncludeList extends _is.IncludeList {
  FoodBridgeProfileIncludeList._({
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodBridgeProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodBridgeProfile.t;
}

class FoodBridgeProfileRepository {
  const FoodBridgeProfileRepository._();

  final attachRow = const FoodBridgeProfileAttachRowRepository._();

  final detachRow = const FoodBridgeProfileDetachRowRepository._();

  /// Returns a list of [FoodBridgeProfile]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<FoodBridgeProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    _is.Transaction? transaction,
    FoodBridgeProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodBridgeProfile>(
      where: where?.call(FoodBridgeProfile.t),
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodBridgeProfile]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `FoodBridgeProfile.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<FoodBridgeProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    FoodBridgeProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodBridgeProfile>(
      where: where?.call(FoodBridgeProfile.t),
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodBridgeProfile] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<FoodBridgeProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    _is.Transaction? transaction,
    FoodBridgeProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodBridgeProfile>(
      where: where?.call(FoodBridgeProfile.t),
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodBridgeProfile] by its [id] or null if no such row exists.
  Future<FoodBridgeProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    FoodBridgeProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodBridgeProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodBridgeProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodBridgeProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> insert(
    _is.DatabaseSession session,
    List<FoodBridgeProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodBridgeProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodBridgeProfile] and returns the inserted row.
  ///
  /// The returned [FoodBridgeProfile] will have its `id` field set.
  Future<FoodBridgeProfile> insertRow(
    _is.DatabaseSession session,
    FoodBridgeProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodBridgeProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodBridgeProfile]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [FoodBridgeProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> upsert(
    _is.DatabaseSession session,
    List<FoodBridgeProfile> rows, {
    required _is.ColumnSelections<FoodBridgeProfileTable> conflictColumns,
    _is.ColumnSelections<FoodBridgeProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodBridgeProfile>(
      rows,
      conflictColumns: conflictColumns(FoodBridgeProfile.t),
      updateColumns: updateColumns?.call(FoodBridgeProfile.t),
      updateWhere: updateWhere?.call(FoodBridgeProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodBridgeProfile] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [FoodBridgeProfile] will have its `id` field set.
  Future<FoodBridgeProfile?> upsertRow(
    _is.DatabaseSession session,
    FoodBridgeProfile row, {
    required _is.ColumnSelections<FoodBridgeProfileTable> conflictColumns,
    _is.ColumnSelections<FoodBridgeProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodBridgeProfile>(
      row,
      conflictColumns: conflictColumns(FoodBridgeProfile.t),
      updateColumns: updateColumns?.call(FoodBridgeProfile.t),
      updateWhere: updateWhere?.call(FoodBridgeProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodBridgeProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> update(
    _is.DatabaseSession session,
    List<FoodBridgeProfile> rows, {
    _is.ColumnSelections<FoodBridgeProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodBridgeProfile>(
      rows,
      columns: columns?.call(FoodBridgeProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodBridgeProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodBridgeProfile> updateRow(
    _is.DatabaseSession session,
    FoodBridgeProfile row, {
    _is.ColumnSelections<FoodBridgeProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodBridgeProfile>(
      row,
      columns: columns?.call(FoodBridgeProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodBridgeProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodBridgeProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodBridgeProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodBridgeProfile>(
      id,
      columnValues: columnValues(FoodBridgeProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodBridgeProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodBridgeProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodBridgeProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodBridgeProfile>(
      columnValues: columnValues(FoodBridgeProfile.t.updateTable),
      where: where(FoodBridgeProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodBridgeProfile]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> delete(
    _is.DatabaseSession session,
    List<FoodBridgeProfile> rows, {
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodBridgeProfile>(
      rows,
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodBridgeProfile].
  Future<FoodBridgeProfile> deleteRow(
    _is.DatabaseSession session,
    FoodBridgeProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodBridgeProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodBridgeProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodBridgeProfileTable> where,
    _is.OrderByBuilder<FoodBridgeProfileTable>? orderBy,
    _is.OrderByListBuilder<FoodBridgeProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodBridgeProfile>(
      where: where(FoodBridgeProfile.t),
      orderBy: orderBy?.call(FoodBridgeProfile.t),
      orderByList: orderByList?.call(FoodBridgeProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodBridgeProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodBridgeProfile>(
      where: where?.call(FoodBridgeProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodBridgeProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodBridgeProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodBridgeProfile>(
      where: where(FoodBridgeProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FoodBridgeProfileAttachRowRepository {
  const FoodBridgeProfileAttachRowRepository._();

  /// Creates a relation between the given [FoodBridgeProfile] and [AuthUser]
  /// by setting the [FoodBridgeProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    FoodBridgeProfile foodBridgeProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (foodBridgeProfile.id == null) {
      throw ArgumentError.notNull('foodBridgeProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $foodBridgeProfile = foodBridgeProfile.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<FoodBridgeProfile>(
      $foodBridgeProfile,
      columns: [FoodBridgeProfile.t.authUserId],
      transaction: transaction,
    );
  }
}

class FoodBridgeProfileDetachRowRepository {
  const FoodBridgeProfileDetachRowRepository._();

  /// Detaches the relation between this [FoodBridgeProfile] and the [AuthUser] set in `authUser`
  /// by setting the [FoodBridgeProfile]'s foreign key `authUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> authUser(
    _is.DatabaseSession session,
    FoodBridgeProfile foodBridgeProfile, {
    _is.Transaction? transaction,
  }) async {
    if (foodBridgeProfile.id == null) {
      throw ArgumentError.notNull('foodBridgeProfile.id');
    }

    var $foodBridgeProfile = foodBridgeProfile.copyWith(authUserId: null);
    await session.db.updateRow<FoodBridgeProfile>(
      $foodBridgeProfile,
      columns: [FoodBridgeProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
