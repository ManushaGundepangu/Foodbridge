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
import '../foodbridge/food_recovery_admin_action.dart' as _i0v0et63;

abstract class FoodRecoveryAdminDecision
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodRecoveryAdminDecision._({
    this.id,
    this.reportId,
    this.recoveryCaseId,
    this.partnerId,
    this.adminAuthUserId,
    required this.action,
    required this.decision,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory FoodRecoveryAdminDecision({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    _is.UuidValue? adminAuthUserId,
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    DateTime? createdAt,
  }) = _FoodRecoveryAdminDecisionImpl;

  factory FoodRecoveryAdminDecision.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FoodRecoveryAdminDecision(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int?,
      recoveryCaseId: jsonSerialization['recoveryCaseId'] as int?,
      partnerId: jsonSerialization['partnerId'] as int?,
      adminAuthUserId: jsonSerialization['adminAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['adminAuthUserId'],
            ),
      action: _i0v0et63.FoodRecoveryAdminAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      decision: jsonSerialization['decision'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = FoodRecoveryAdminDecisionTable();

  static const db = FoodRecoveryAdminDecisionRepository._();

  @override
  int? id;

  int? reportId;

  int? recoveryCaseId;

  int? partnerId;

  _is.UuidValue? adminAuthUserId;

  _i0v0et63.FoodRecoveryAdminAction action;

  String decision;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodRecoveryAdminDecision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodRecoveryAdminDecision copyWith({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    _is.UuidValue? adminAuthUserId = const _is.$UndefinedUuidValue(),
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryAdminDecision',
      if (id != null) 'id': id,
      if (reportId != null) 'reportId': reportId,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      if (partnerId != null) 'partnerId': partnerId,
      if (adminAuthUserId != null) 'adminAuthUserId': adminAuthUserId?.toJson(),
      'action': action.toJson(),
      'decision': decision,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryAdminDecision',
      if (id != null) 'id': id,
      if (reportId != null) 'reportId': reportId,
      if (recoveryCaseId != null) 'recoveryCaseId': recoveryCaseId,
      if (partnerId != null) 'partnerId': partnerId,
      'action': action.toJson(),
      'decision': decision,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static FoodRecoveryAdminDecisionInclude include() {
    return FoodRecoveryAdminDecisionInclude._();
  }

  static FoodRecoveryAdminDecisionIncludeList includeList({
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    FoodRecoveryAdminDecisionInclude? include,
  }) {
    return FoodRecoveryAdminDecisionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryAdminDecisionImpl extends FoodRecoveryAdminDecision {
  _FoodRecoveryAdminDecisionImpl({
    int? id,
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    _is.UuidValue? adminAuthUserId,
    required _i0v0et63.FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         recoveryCaseId: recoveryCaseId,
         partnerId: partnerId,
         adminAuthUserId: adminAuthUserId,
         action: action,
         decision: decision,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryAdminDecision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodRecoveryAdminDecision copyWith({
    Object? id = _Undefined,
    Object? reportId = _Undefined,
    Object? recoveryCaseId = _Undefined,
    Object? partnerId = _Undefined,
    _is.UuidValue? adminAuthUserId = const _is.$UndefinedUuidValue(),
    _i0v0et63.FoodRecoveryAdminAction? action,
    String? decision,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return FoodRecoveryAdminDecision(
      id: id is int? ? id : this.id,
      reportId: reportId is int? ? reportId : this.reportId,
      recoveryCaseId: recoveryCaseId is int?
          ? recoveryCaseId
          : this.recoveryCaseId,
      partnerId: partnerId is int? ? partnerId : this.partnerId,
      adminAuthUserId: adminAuthUserId is _is.UndefinedSentinel
          ? this.adminAuthUserId
          : adminAuthUserId,
      action: action ?? this.action,
      decision: decision ?? this.decision,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FoodRecoveryAdminDecisionUpdateTable
    extends _is.UpdateTable<FoodRecoveryAdminDecisionTable> {
  FoodRecoveryAdminDecisionUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int? value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<int, int> recoveryCaseId(int? value) => _is.ColumnValue(
    table.recoveryCaseId,
    value,
  );

  _is.ColumnValue<int, int> partnerId(int? value) => _is.ColumnValue(
    table.partnerId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> adminAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.adminAuthUserId,
    value,
  );

  _is.ColumnValue<
    _i0v0et63.FoodRecoveryAdminAction,
    _i0v0et63.FoodRecoveryAdminAction
  >
  action(_i0v0et63.FoodRecoveryAdminAction value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> decision(String value) => _is.ColumnValue(
    table.decision,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class FoodRecoveryAdminDecisionTable extends _is.Table<int?> {
  FoodRecoveryAdminDecisionTable({super.tableRelation})
    : super(tableName: 'food_recovery_admin_decision') {
    updateTable = FoodRecoveryAdminDecisionUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    recoveryCaseId = _is.ColumnInt(
      'recoveryCaseId',
      this,
    );
    partnerId = _is.ColumnInt(
      'partnerId',
      this,
    );
    adminAuthUserId = _is.ColumnUuid(
      'adminAuthUserId',
      this,
    );
    action = _is.ColumnEnum(
      'action',
      this,
      _is.EnumSerialization.byName,
    );
    decision = _is.ColumnString(
      'decision',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final FoodRecoveryAdminDecisionUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  late final _is.ColumnInt recoveryCaseId;

  late final _is.ColumnInt partnerId;

  late final _is.ColumnUuid adminAuthUserId;

  late final _is.ColumnEnum<_i0v0et63.FoodRecoveryAdminAction> action;

  late final _is.ColumnString decision;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    recoveryCaseId,
    partnerId,
    adminAuthUserId,
    action,
    decision,
    notes,
    createdAt,
  ];
}

class FoodRecoveryAdminDecisionInclude extends _is.IncludeObject {
  FoodRecoveryAdminDecisionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodRecoveryAdminDecision.t;
}

class FoodRecoveryAdminDecisionIncludeList extends _is.IncludeList {
  FoodRecoveryAdminDecisionIncludeList._({
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodRecoveryAdminDecision.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodRecoveryAdminDecision.t;
}

class FoodRecoveryAdminDecisionRepository {
  const FoodRecoveryAdminDecisionRepository._();

  /// Returns a list of [FoodRecoveryAdminDecision]s matching the given query parameters.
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
  Future<List<FoodRecoveryAdminDecision>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodRecoveryAdminDecision>(
      where: where?.call(FoodRecoveryAdminDecision.t),
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodRecoveryAdminDecision]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodRecoveryAdminDecision.t`.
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
  _ida.Stream<List<FoodRecoveryAdminDecision>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodRecoveryAdminDecision>(
      where: where?.call(FoodRecoveryAdminDecision.t),
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodRecoveryAdminDecision] matching the given query parameters.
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
  Future<FoodRecoveryAdminDecision?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodRecoveryAdminDecision>(
      where: where?.call(FoodRecoveryAdminDecision.t),
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodRecoveryAdminDecision] by its [id] or null if no such row exists.
  Future<FoodRecoveryAdminDecision?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodRecoveryAdminDecision>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodRecoveryAdminDecision]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodRecoveryAdminDecision]s will have their `id` fields set.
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
  Future<List<FoodRecoveryAdminDecision>> insert(
    _is.DatabaseSession session,
    List<FoodRecoveryAdminDecision> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodRecoveryAdminDecision>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodRecoveryAdminDecision] and returns the inserted row.
  ///
  /// The returned [FoodRecoveryAdminDecision] will have its `id` field set.
  Future<FoodRecoveryAdminDecision> insertRow(
    _is.DatabaseSession session,
    FoodRecoveryAdminDecision row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodRecoveryAdminDecision>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodRecoveryAdminDecision]s in the list and returns the resulting rows.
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
  /// The returned [FoodRecoveryAdminDecision]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryAdminDecision>> upsert(
    _is.DatabaseSession session,
    List<FoodRecoveryAdminDecision> rows, {
    required _is.ColumnSelections<FoodRecoveryAdminDecisionTable>
    conflictColumns,
    _is.ColumnSelections<FoodRecoveryAdminDecisionTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodRecoveryAdminDecision>(
      rows,
      conflictColumns: conflictColumns(FoodRecoveryAdminDecision.t),
      updateColumns: updateColumns?.call(FoodRecoveryAdminDecision.t),
      updateWhere: updateWhere?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodRecoveryAdminDecision] and returns the resulting row.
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
  /// The returned [FoodRecoveryAdminDecision] will have its `id` field set.
  Future<FoodRecoveryAdminDecision?> upsertRow(
    _is.DatabaseSession session,
    FoodRecoveryAdminDecision row, {
    required _is.ColumnSelections<FoodRecoveryAdminDecisionTable>
    conflictColumns,
    _is.ColumnSelections<FoodRecoveryAdminDecisionTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodRecoveryAdminDecision>(
      row,
      conflictColumns: conflictColumns(FoodRecoveryAdminDecision.t),
      updateColumns: updateColumns?.call(FoodRecoveryAdminDecision.t),
      updateWhere: updateWhere?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryAdminDecision]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryAdminDecision>> update(
    _is.DatabaseSession session,
    List<FoodRecoveryAdminDecision> rows, {
    _is.ColumnSelections<FoodRecoveryAdminDecisionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodRecoveryAdminDecision>(
      rows,
      columns: columns?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodRecoveryAdminDecision]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodRecoveryAdminDecision> updateRow(
    _is.DatabaseSession session,
    FoodRecoveryAdminDecision row, {
    _is.ColumnSelections<FoodRecoveryAdminDecisionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodRecoveryAdminDecision>(
      row,
      columns: columns?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodRecoveryAdminDecision] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodRecoveryAdminDecision?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodRecoveryAdminDecisionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodRecoveryAdminDecision>(
      id,
      columnValues: columnValues(FoodRecoveryAdminDecision.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryAdminDecision]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryAdminDecision>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodRecoveryAdminDecisionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodRecoveryAdminDecision>(
      columnValues: columnValues(FoodRecoveryAdminDecision.t.updateTable),
      where: where(FoodRecoveryAdminDecision.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodRecoveryAdminDecision]s in the list and returns the deleted rows.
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
  Future<List<FoodRecoveryAdminDecision>> delete(
    _is.DatabaseSession session,
    List<FoodRecoveryAdminDecision> rows, {
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodRecoveryAdminDecision>(
      rows,
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodRecoveryAdminDecision].
  Future<FoodRecoveryAdminDecision> deleteRow(
    _is.DatabaseSession session,
    FoodRecoveryAdminDecision row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodRecoveryAdminDecision>(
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
  Future<List<FoodRecoveryAdminDecision>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable> where,
    _is.OrderByBuilder<FoodRecoveryAdminDecisionTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryAdminDecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodRecoveryAdminDecision>(
      where: where(FoodRecoveryAdminDecision.t),
      orderBy: orderBy?.call(FoodRecoveryAdminDecision.t),
      orderByList: orderByList?.call(FoodRecoveryAdminDecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodRecoveryAdminDecision>(
      where: where?.call(FoodRecoveryAdminDecision.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodRecoveryAdminDecision] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryAdminDecisionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodRecoveryAdminDecision>(
      where: where(FoodRecoveryAdminDecision.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
