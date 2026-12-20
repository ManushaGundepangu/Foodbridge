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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../foodbridge/food_category.dart' as _izqg14q3;
import '../foodbridge/food_donation_status.dart' as _is7o5my4;
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_type.dart' as _iorawfoy;

abstract class FoodDonation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodDonation._({
    this.id,
    this.donorProfileId,
    required this.foodName,
    this.description,
    required this.category,
    required this.foodType,
    required this.quantity,
    double? remainingQuantity,
    required this.quantityUnit,
    this.peopleServed,
    required this.preparationAt,
    required this.expiresAt,
    required this.pickupAddress,
    this.pickupInstructions,
    required this.safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : remainingQuantity = remainingQuantity ?? 0.0,
       status = status ?? _is7o5my4.FoodDonationStatus.available,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodDonation({
    int? id,
    int? donorProfileId,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    double? remainingQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required bool safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodDonationImpl;

  factory FoodDonation.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodDonation(
      id: jsonSerialization['id'] as int?,
      donorProfileId: jsonSerialization['donorProfileId'] as int?,
      foodName: jsonSerialization['foodName'] as String,
      description: jsonSerialization['description'] as String?,
      category: _izqg14q3.FoodCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      foodType: _iorawfoy.FoodType.fromJson(
        (jsonSerialization['foodType'] as String),
      ),
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      remainingQuantity: (jsonSerialization['remainingQuantity'] as num?)
          ?.toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      peopleServed: jsonSerialization['peopleServed'] as int?,
      preparationAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['preparationAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      pickupInstructions: jsonSerialization['pickupInstructions'] as String?,
      safetyDeclarationAccepted: _is.BoolJsonExtension.fromJson(
        jsonSerialization['safetyDeclarationAccepted'],
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _is7o5my4.FoodDonationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = FoodDonationTable();

  static const db = FoodDonationRepository._();

  @override
  int? id;

  /// The donor profile is set from the authenticated account on the server.
  int? donorProfileId;

  String foodName;

  String? description;

  _izqg14q3.FoodCategory category;

  _iorawfoy.FoodType foodType;

  double quantity;

  double remainingQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  int? peopleServed;

  DateTime preparationAt;

  DateTime expiresAt;

  String pickupAddress;

  String? pickupInstructions;

  bool safetyDeclarationAccepted;

  _is7o5my4.FoodDonationStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodDonation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodDonation copyWith({
    int? id,
    int? donorProfileId,
    String? foodName,
    String? description,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    double? remainingQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    int? peopleServed,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    String? pickupInstructions,
    bool? safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodDonation',
      if (id != null) 'id': id,
      if (donorProfileId != null) 'donorProfileId': donorProfileId,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'remainingQuantity': remainingQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodDonation',
      if (id != null) 'id': id,
      'foodName': foodName,
      if (description != null) 'description': description,
      'category': category.toJson(),
      'foodType': foodType.toJson(),
      'quantity': quantity,
      'remainingQuantity': remainingQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (peopleServed != null) 'peopleServed': peopleServed,
      'preparationAt': preparationAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'pickupAddress': pickupAddress,
      if (pickupInstructions != null) 'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FoodDonationInclude include() {
    return FoodDonationInclude._();
  }

  static FoodDonationIncludeList includeList({
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    FoodDonationInclude? include,
  }) {
    return FoodDonationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodDonationImpl extends FoodDonation {
  _FoodDonationImpl({
    int? id,
    int? donorProfileId,
    required String foodName,
    String? description,
    required _izqg14q3.FoodCategory category,
    required _iorawfoy.FoodType foodType,
    required double quantity,
    double? remainingQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    String? pickupInstructions,
    required bool safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         donorProfileId: donorProfileId,
         foodName: foodName,
         description: description,
         category: category,
         foodType: foodType,
         quantity: quantity,
         remainingQuantity: remainingQuantity,
         quantityUnit: quantityUnit,
         peopleServed: peopleServed,
         preparationAt: preparationAt,
         expiresAt: expiresAt,
         pickupAddress: pickupAddress,
         pickupInstructions: pickupInstructions,
         safetyDeclarationAccepted: safetyDeclarationAccepted,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodDonation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodDonation copyWith({
    Object? id = _Undefined,
    Object? donorProfileId = _Undefined,
    String? foodName,
    Object? description = _Undefined,
    _izqg14q3.FoodCategory? category,
    _iorawfoy.FoodType? foodType,
    double? quantity,
    double? remainingQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? peopleServed = _Undefined,
    DateTime? preparationAt,
    DateTime? expiresAt,
    String? pickupAddress,
    Object? pickupInstructions = _Undefined,
    bool? safetyDeclarationAccepted,
    _is7o5my4.FoodDonationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodDonation(
      id: id is int? ? id : this.id,
      donorProfileId: donorProfileId is int?
          ? donorProfileId
          : this.donorProfileId,
      foodName: foodName ?? this.foodName,
      description: description is String? ? description : this.description,
      category: category ?? this.category,
      foodType: foodType ?? this.foodType,
      quantity: quantity ?? this.quantity,
      remainingQuantity: remainingQuantity ?? this.remainingQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      peopleServed: peopleServed is int? ? peopleServed : this.peopleServed,
      preparationAt: preparationAt ?? this.preparationAt,
      expiresAt: expiresAt ?? this.expiresAt,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      pickupInstructions: pickupInstructions is String?
          ? pickupInstructions
          : this.pickupInstructions,
      safetyDeclarationAccepted:
          safetyDeclarationAccepted ?? this.safetyDeclarationAccepted,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FoodDonationUpdateTable extends _is.UpdateTable<FoodDonationTable> {
  FoodDonationUpdateTable(super.table);

  _is.ColumnValue<int, int> donorProfileId(int? value) => _is.ColumnValue(
    table.donorProfileId,
    value,
  );

  _is.ColumnValue<String, String> foodName(String value) => _is.ColumnValue(
    table.foodName,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_izqg14q3.FoodCategory, _izqg14q3.FoodCategory> category(
    _izqg14q3.FoodCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_iorawfoy.FoodType, _iorawfoy.FoodType> foodType(
    _iorawfoy.FoodType value,
  ) => _is.ColumnValue(
    table.foodType,
    value,
  );

  _is.ColumnValue<double, double> quantity(double value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<double, double> remainingQuantity(double value) =>
      _is.ColumnValue(
        table.remainingQuantity,
        value,
      );

  _is.ColumnValue<_i267hhdk.FoodQuantityUnit, _i267hhdk.FoodQuantityUnit>
  quantityUnit(_i267hhdk.FoodQuantityUnit value) => _is.ColumnValue(
    table.quantityUnit,
    value,
  );

  _is.ColumnValue<int, int> peopleServed(int? value) => _is.ColumnValue(
    table.peopleServed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> preparationAt(DateTime value) =>
      _is.ColumnValue(
        table.preparationAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<String, String> pickupAddress(String value) =>
      _is.ColumnValue(
        table.pickupAddress,
        value,
      );

  _is.ColumnValue<String, String> pickupInstructions(String? value) =>
      _is.ColumnValue(
        table.pickupInstructions,
        value,
      );

  _is.ColumnValue<bool, bool> safetyDeclarationAccepted(bool value) =>
      _is.ColumnValue(
        table.safetyDeclarationAccepted,
        value,
      );

  _is.ColumnValue<_is7o5my4.FoodDonationStatus, _is7o5my4.FoodDonationStatus>
  status(_is7o5my4.FoodDonationStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class FoodDonationTable extends _is.Table<int?> {
  FoodDonationTable({super.tableRelation}) : super(tableName: 'food_donation') {
    updateTable = FoodDonationUpdateTable(this);
    donorProfileId = _is.ColumnInt(
      'donorProfileId',
      this,
    );
    foodName = _is.ColumnString(
      'foodName',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    foodType = _is.ColumnEnum(
      'foodType',
      this,
      _is.EnumSerialization.byName,
    );
    quantity = _is.ColumnDouble(
      'quantity',
      this,
    );
    remainingQuantity = _is.ColumnDouble(
      'remainingQuantity',
      this,
      hasDefault: true,
    );
    quantityUnit = _is.ColumnEnum(
      'quantityUnit',
      this,
      _is.EnumSerialization.byName,
    );
    peopleServed = _is.ColumnInt(
      'peopleServed',
      this,
    );
    preparationAt = _is.ColumnDateTime(
      'preparationAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    pickupAddress = _is.ColumnString(
      'pickupAddress',
      this,
    );
    pickupInstructions = _is.ColumnString(
      'pickupInstructions',
      this,
    );
    safetyDeclarationAccepted = _is.ColumnBool(
      'safetyDeclarationAccepted',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final FoodDonationUpdateTable updateTable;

  /// The donor profile is set from the authenticated account on the server.
  late final _is.ColumnInt donorProfileId;

  late final _is.ColumnString foodName;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_izqg14q3.FoodCategory> category;

  late final _is.ColumnEnum<_iorawfoy.FoodType> foodType;

  late final _is.ColumnDouble quantity;

  late final _is.ColumnDouble remainingQuantity;

  late final _is.ColumnEnum<_i267hhdk.FoodQuantityUnit> quantityUnit;

  late final _is.ColumnInt peopleServed;

  late final _is.ColumnDateTime preparationAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnString pickupAddress;

  late final _is.ColumnString pickupInstructions;

  late final _is.ColumnBool safetyDeclarationAccepted;

  late final _is.ColumnEnum<_is7o5my4.FoodDonationStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    donorProfileId,
    foodName,
    description,
    category,
    foodType,
    quantity,
    remainingQuantity,
    quantityUnit,
    peopleServed,
    preparationAt,
    expiresAt,
    pickupAddress,
    pickupInstructions,
    safetyDeclarationAccepted,
    status,
    createdAt,
    updatedAt,
  ];
}

class FoodDonationInclude extends _is.IncludeObject {
  FoodDonationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodDonation.t;
}

class FoodDonationIncludeList extends _is.IncludeList {
  FoodDonationIncludeList._({
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodDonation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodDonation.t;
}

class FoodDonationRepository {
  const FoodDonationRepository._();

  /// Returns a list of [FoodDonation]s matching the given query parameters.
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
  Future<List<FoodDonation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodDonation>(
      where: where?.call(FoodDonation.t),
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodDonation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodDonation.t`.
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
  _ida.Stream<List<FoodDonation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodDonation>(
      where: where?.call(FoodDonation.t),
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodDonation] matching the given query parameters.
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
  Future<FoodDonation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodDonation>(
      where: where?.call(FoodDonation.t),
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodDonation] by its [id] or null if no such row exists.
  Future<FoodDonation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodDonation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodDonation]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodDonation]s will have their `id` fields set.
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
  Future<List<FoodDonation>> insert(
    _is.DatabaseSession session,
    List<FoodDonation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodDonation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodDonation] and returns the inserted row.
  ///
  /// The returned [FoodDonation] will have its `id` field set.
  Future<FoodDonation> insertRow(
    _is.DatabaseSession session,
    FoodDonation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodDonation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodDonation]s in the list and returns the resulting rows.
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
  /// The returned [FoodDonation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodDonation>> upsert(
    _is.DatabaseSession session,
    List<FoodDonation> rows, {
    required _is.ColumnSelections<FoodDonationTable> conflictColumns,
    _is.ColumnSelections<FoodDonationTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodDonationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodDonation>(
      rows,
      conflictColumns: conflictColumns(FoodDonation.t),
      updateColumns: updateColumns?.call(FoodDonation.t),
      updateWhere: updateWhere?.call(FoodDonation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodDonation] and returns the resulting row.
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
  /// The returned [FoodDonation] will have its `id` field set.
  Future<FoodDonation?> upsertRow(
    _is.DatabaseSession session,
    FoodDonation row, {
    required _is.ColumnSelections<FoodDonationTable> conflictColumns,
    _is.ColumnSelections<FoodDonationTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodDonationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodDonation>(
      row,
      conflictColumns: conflictColumns(FoodDonation.t),
      updateColumns: updateColumns?.call(FoodDonation.t),
      updateWhere: updateWhere?.call(FoodDonation.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodDonation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodDonation>> update(
    _is.DatabaseSession session,
    List<FoodDonation> rows, {
    _is.ColumnSelections<FoodDonationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodDonation>(
      rows,
      columns: columns?.call(FoodDonation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodDonation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodDonation> updateRow(
    _is.DatabaseSession session,
    FoodDonation row, {
    _is.ColumnSelections<FoodDonationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodDonation>(
      row,
      columns: columns?.call(FoodDonation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodDonation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodDonation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodDonationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodDonation>(
      id,
      columnValues: columnValues(FoodDonation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodDonation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodDonation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodDonationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FoodDonationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodDonation>(
      columnValues: columnValues(FoodDonation.t.updateTable),
      where: where(FoodDonation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodDonation]s in the list and returns the deleted rows.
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
  Future<List<FoodDonation>> delete(
    _is.DatabaseSession session,
    List<FoodDonation> rows, {
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodDonation>(
      rows,
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodDonation].
  Future<FoodDonation> deleteRow(
    _is.DatabaseSession session,
    FoodDonation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodDonation>(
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
  Future<List<FoodDonation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodDonationTable> where,
    _is.OrderByBuilder<FoodDonationTable>? orderBy,
    _is.OrderByListBuilder<FoodDonationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodDonation>(
      where: where(FoodDonation.t),
      orderBy: orderBy?.call(FoodDonation.t),
      orderByList: orderByList?.call(FoodDonation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodDonationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodDonation>(
      where: where?.call(FoodDonation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodDonation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodDonationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodDonation>(
      where: where(FoodDonation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
