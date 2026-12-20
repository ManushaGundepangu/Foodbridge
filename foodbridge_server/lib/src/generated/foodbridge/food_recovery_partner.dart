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
import '../foodbridge/food_recovery_partner_category.dart' as _i2javfk6;

abstract class FoodRecoveryPartner
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodRecoveryPartner._({
    this.id,
    this.profileId,
    required this.category,
    bool? isVerified,
    bool? isActive,
    this.verifiedByAuthUserId,
    this.verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isVerified = isVerified ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRecoveryPartner({
    int? id,
    int? profileId,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    bool? isVerified,
    bool? isActive,
    _is.UuidValue? verifiedByAuthUserId,
    DateTime? verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodRecoveryPartnerImpl;

  factory FoodRecoveryPartner.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRecoveryPartner(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int?,
      category: _i2javfk6.FoodRecoveryPartnerCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      verifiedByAuthUserId: jsonSerialization['verifiedByAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['verifiedByAuthUserId'],
            ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = FoodRecoveryPartnerTable();

  static const db = FoodRecoveryPartnerRepository._();

  @override
  int? id;

  int? profileId;

  _i2javfk6.FoodRecoveryPartnerCategory category;

  bool isVerified;

  bool isActive;

  _is.UuidValue? verifiedByAuthUserId;

  DateTime? verifiedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodRecoveryPartner]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodRecoveryPartner copyWith({
    int? id,
    int? profileId,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    _is.UuidValue? verifiedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryPartner',
      if (id != null) 'id': id,
      if (profileId != null) 'profileId': profileId,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      if (verifiedByAuthUserId != null)
        'verifiedByAuthUserId': verifiedByAuthUserId?.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryPartner',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'isVerified': isVerified,
      'isActive': isActive,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FoodRecoveryPartnerInclude include() {
    return FoodRecoveryPartnerInclude._();
  }

  static FoodRecoveryPartnerIncludeList includeList({
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    FoodRecoveryPartnerInclude? include,
  }) {
    return FoodRecoveryPartnerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryPartnerImpl extends FoodRecoveryPartner {
  _FoodRecoveryPartnerImpl({
    int? id,
    int? profileId,
    required _i2javfk6.FoodRecoveryPartnerCategory category,
    bool? isVerified,
    bool? isActive,
    _is.UuidValue? verifiedByAuthUserId,
    DateTime? verifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         category: category,
         isVerified: isVerified,
         isActive: isActive,
         verifiedByAuthUserId: verifiedByAuthUserId,
         verifiedAt: verifiedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryPartner]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodRecoveryPartner copyWith({
    Object? id = _Undefined,
    Object? profileId = _Undefined,
    _i2javfk6.FoodRecoveryPartnerCategory? category,
    bool? isVerified,
    bool? isActive,
    _is.UuidValue? verifiedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryPartner(
      id: id is int? ? id : this.id,
      profileId: profileId is int? ? profileId : this.profileId,
      category: category ?? this.category,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      verifiedByAuthUserId: verifiedByAuthUserId is _is.UndefinedSentinel
          ? this.verifiedByAuthUserId
          : verifiedByAuthUserId,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FoodRecoveryPartnerUpdateTable
    extends _is.UpdateTable<FoodRecoveryPartnerTable> {
  FoodRecoveryPartnerUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int? value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<
    _i2javfk6.FoodRecoveryPartnerCategory,
    _i2javfk6.FoodRecoveryPartnerCategory
  >
  category(_i2javfk6.FoodRecoveryPartnerCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<bool, bool> isVerified(bool value) => _is.ColumnValue(
    table.isVerified,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> verifiedByAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.verifiedByAuthUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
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

class FoodRecoveryPartnerTable extends _is.Table<int?> {
  FoodRecoveryPartnerTable({super.tableRelation})
    : super(tableName: 'food_recovery_partner') {
    updateTable = FoodRecoveryPartnerUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    isVerified = _is.ColumnBool(
      'isVerified',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    verifiedByAuthUserId = _is.ColumnUuid(
      'verifiedByAuthUserId',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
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

  late final FoodRecoveryPartnerUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  late final _is.ColumnEnum<_i2javfk6.FoodRecoveryPartnerCategory> category;

  late final _is.ColumnBool isVerified;

  late final _is.ColumnBool isActive;

  late final _is.ColumnUuid verifiedByAuthUserId;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    category,
    isVerified,
    isActive,
    verifiedByAuthUserId,
    verifiedAt,
    createdAt,
    updatedAt,
  ];
}

class FoodRecoveryPartnerInclude extends _is.IncludeObject {
  FoodRecoveryPartnerInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodRecoveryPartner.t;
}

class FoodRecoveryPartnerIncludeList extends _is.IncludeList {
  FoodRecoveryPartnerIncludeList._({
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodRecoveryPartner.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodRecoveryPartner.t;
}

class FoodRecoveryPartnerRepository {
  const FoodRecoveryPartnerRepository._();

  /// Returns a list of [FoodRecoveryPartner]s matching the given query parameters.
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
  Future<List<FoodRecoveryPartner>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodRecoveryPartner>(
      where: where?.call(FoodRecoveryPartner.t),
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodRecoveryPartner]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodRecoveryPartner.t`.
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
  _ida.Stream<List<FoodRecoveryPartner>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodRecoveryPartner>(
      where: where?.call(FoodRecoveryPartner.t),
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodRecoveryPartner] matching the given query parameters.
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
  Future<FoodRecoveryPartner?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodRecoveryPartner>(
      where: where?.call(FoodRecoveryPartner.t),
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodRecoveryPartner] by its [id] or null if no such row exists.
  Future<FoodRecoveryPartner?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodRecoveryPartner>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodRecoveryPartner]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodRecoveryPartner]s will have their `id` fields set.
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
  Future<List<FoodRecoveryPartner>> insert(
    _is.DatabaseSession session,
    List<FoodRecoveryPartner> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodRecoveryPartner>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodRecoveryPartner] and returns the inserted row.
  ///
  /// The returned [FoodRecoveryPartner] will have its `id` field set.
  Future<FoodRecoveryPartner> insertRow(
    _is.DatabaseSession session,
    FoodRecoveryPartner row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodRecoveryPartner>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodRecoveryPartner]s in the list and returns the resulting rows.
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
  /// The returned [FoodRecoveryPartner]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryPartner>> upsert(
    _is.DatabaseSession session,
    List<FoodRecoveryPartner> rows, {
    required _is.ColumnSelections<FoodRecoveryPartnerTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryPartnerTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodRecoveryPartner>(
      rows,
      conflictColumns: conflictColumns(FoodRecoveryPartner.t),
      updateColumns: updateColumns?.call(FoodRecoveryPartner.t),
      updateWhere: updateWhere?.call(FoodRecoveryPartner.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodRecoveryPartner] and returns the resulting row.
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
  /// The returned [FoodRecoveryPartner] will have its `id` field set.
  Future<FoodRecoveryPartner?> upsertRow(
    _is.DatabaseSession session,
    FoodRecoveryPartner row, {
    required _is.ColumnSelections<FoodRecoveryPartnerTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryPartnerTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodRecoveryPartner>(
      row,
      conflictColumns: conflictColumns(FoodRecoveryPartner.t),
      updateColumns: updateColumns?.call(FoodRecoveryPartner.t),
      updateWhere: updateWhere?.call(FoodRecoveryPartner.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryPartner]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryPartner>> update(
    _is.DatabaseSession session,
    List<FoodRecoveryPartner> rows, {
    _is.ColumnSelections<FoodRecoveryPartnerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodRecoveryPartner>(
      rows,
      columns: columns?.call(FoodRecoveryPartner.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodRecoveryPartner]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodRecoveryPartner> updateRow(
    _is.DatabaseSession session,
    FoodRecoveryPartner row, {
    _is.ColumnSelections<FoodRecoveryPartnerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodRecoveryPartner>(
      row,
      columns: columns?.call(FoodRecoveryPartner.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodRecoveryPartner] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodRecoveryPartner?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodRecoveryPartnerUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodRecoveryPartner>(
      id,
      columnValues: columnValues(FoodRecoveryPartner.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryPartner]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryPartner>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodRecoveryPartnerUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodRecoveryPartnerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodRecoveryPartner>(
      columnValues: columnValues(FoodRecoveryPartner.t.updateTable),
      where: where(FoodRecoveryPartner.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodRecoveryPartner]s in the list and returns the deleted rows.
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
  Future<List<FoodRecoveryPartner>> delete(
    _is.DatabaseSession session,
    List<FoodRecoveryPartner> rows, {
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodRecoveryPartner>(
      rows,
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodRecoveryPartner].
  Future<FoodRecoveryPartner> deleteRow(
    _is.DatabaseSession session,
    FoodRecoveryPartner row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodRecoveryPartner>(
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
  Future<List<FoodRecoveryPartner>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryPartnerTable> where,
    _is.OrderByBuilder<FoodRecoveryPartnerTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryPartnerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodRecoveryPartner>(
      where: where(FoodRecoveryPartner.t),
      orderBy: orderBy?.call(FoodRecoveryPartner.t),
      orderByList: orderByList?.call(FoodRecoveryPartner.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryPartnerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodRecoveryPartner>(
      where: where?.call(FoodRecoveryPartner.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodRecoveryPartner] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryPartnerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodRecoveryPartner>(
      where: where(FoodRecoveryPartner.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
