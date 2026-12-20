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
import '../foodbridge/food_recovery_offer_status.dart' as _i1dhnaw0;

abstract class FoodRecoveryOffer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['offeredAt']),
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
      collectionNotes: jsonSerialization['collectionNotes'] as String?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = FoodRecoveryOfferTable();

  static const db = FoodRecoveryOfferRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodRecoveryOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodRecoveryOffer copyWith({
    int? id,
    int? recoveryCaseId,
    int? partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    String? response,
    DateTime? offeredAt,
    DateTime? respondedAt = const _is.$UndefinedDateTime(),
    DateTime? collectedAt = const _is.$UndefinedDateTime(),
    String? collectionNotes,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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

  static FoodRecoveryOfferInclude include() {
    return FoodRecoveryOfferInclude._();
  }

  static FoodRecoveryOfferIncludeList includeList({
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    FoodRecoveryOfferInclude? include,
  }) {
    return FoodRecoveryOfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  FoodRecoveryOffer copyWith({
    Object? id = _Undefined,
    int? recoveryCaseId,
    int? partnerId,
    _i1dhnaw0.FoodRecoveryOfferStatus? status,
    Object? response = _Undefined,
    DateTime? offeredAt,
    DateTime? respondedAt = const _is.$UndefinedDateTime(),
    DateTime? collectedAt = const _is.$UndefinedDateTime(),
    Object? collectionNotes = _Undefined,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return FoodRecoveryOffer(
      id: id is int? ? id : this.id,
      recoveryCaseId: recoveryCaseId ?? this.recoveryCaseId,
      partnerId: partnerId ?? this.partnerId,
      status: status ?? this.status,
      response: response is String? ? response : this.response,
      offeredAt: offeredAt ?? this.offeredAt,
      respondedAt: respondedAt is _is.UndefinedSentinel
          ? this.respondedAt
          : respondedAt,
      collectedAt: collectedAt is _is.UndefinedSentinel
          ? this.collectedAt
          : collectedAt,
      collectionNotes: collectionNotes is String?
          ? collectionNotes
          : this.collectionNotes,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FoodRecoveryOfferUpdateTable
    extends _is.UpdateTable<FoodRecoveryOfferTable> {
  FoodRecoveryOfferUpdateTable(super.table);

  _is.ColumnValue<int, int> recoveryCaseId(int value) => _is.ColumnValue(
    table.recoveryCaseId,
    value,
  );

  _is.ColumnValue<int, int> partnerId(int value) => _is.ColumnValue(
    table.partnerId,
    value,
  );

  _is.ColumnValue<
    _i1dhnaw0.FoodRecoveryOfferStatus,
    _i1dhnaw0.FoodRecoveryOfferStatus
  >
  status(_i1dhnaw0.FoodRecoveryOfferStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> response(String? value) => _is.ColumnValue(
    table.response,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> offeredAt(DateTime value) =>
      _is.ColumnValue(
        table.offeredAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> respondedAt(DateTime? value) =>
      _is.ColumnValue(
        table.respondedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> collectedAt(DateTime? value) =>
      _is.ColumnValue(
        table.collectedAt,
        value,
      );

  _is.ColumnValue<String, String> collectionNotes(String? value) =>
      _is.ColumnValue(
        table.collectionNotes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class FoodRecoveryOfferTable extends _is.Table<int?> {
  FoodRecoveryOfferTable({super.tableRelation})
    : super(tableName: 'food_recovery_offer') {
    updateTable = FoodRecoveryOfferUpdateTable(this);
    recoveryCaseId = _is.ColumnInt(
      'recoveryCaseId',
      this,
    );
    partnerId = _is.ColumnInt(
      'partnerId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    response = _is.ColumnString(
      'response',
      this,
    );
    offeredAt = _is.ColumnDateTime(
      'offeredAt',
      this,
      hasDefault: true,
    );
    respondedAt = _is.ColumnDateTime(
      'respondedAt',
      this,
    );
    collectedAt = _is.ColumnDateTime(
      'collectedAt',
      this,
    );
    collectionNotes = _is.ColumnString(
      'collectionNotes',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final FoodRecoveryOfferUpdateTable updateTable;

  late final _is.ColumnInt recoveryCaseId;

  late final _is.ColumnInt partnerId;

  late final _is.ColumnEnum<_i1dhnaw0.FoodRecoveryOfferStatus> status;

  late final _is.ColumnString response;

  late final _is.ColumnDateTime offeredAt;

  late final _is.ColumnDateTime respondedAt;

  late final _is.ColumnDateTime collectedAt;

  late final _is.ColumnString collectionNotes;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    recoveryCaseId,
    partnerId,
    status,
    response,
    offeredAt,
    respondedAt,
    collectedAt,
    collectionNotes,
    completedAt,
    updatedAt,
  ];
}

class FoodRecoveryOfferInclude extends _is.IncludeObject {
  FoodRecoveryOfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodRecoveryOffer.t;
}

class FoodRecoveryOfferIncludeList extends _is.IncludeList {
  FoodRecoveryOfferIncludeList._({
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodRecoveryOffer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodRecoveryOffer.t;
}

class FoodRecoveryOfferRepository {
  const FoodRecoveryOfferRepository._();

  /// Returns a list of [FoodRecoveryOffer]s matching the given query parameters.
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
  Future<List<FoodRecoveryOffer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodRecoveryOffer>(
      where: where?.call(FoodRecoveryOffer.t),
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodRecoveryOffer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodRecoveryOffer.t`.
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
  _ida.Stream<List<FoodRecoveryOffer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodRecoveryOffer>(
      where: where?.call(FoodRecoveryOffer.t),
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodRecoveryOffer] matching the given query parameters.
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
  Future<FoodRecoveryOffer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodRecoveryOffer>(
      where: where?.call(FoodRecoveryOffer.t),
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodRecoveryOffer] by its [id] or null if no such row exists.
  Future<FoodRecoveryOffer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodRecoveryOffer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodRecoveryOffer]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodRecoveryOffer]s will have their `id` fields set.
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
  Future<List<FoodRecoveryOffer>> insert(
    _is.DatabaseSession session,
    List<FoodRecoveryOffer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodRecoveryOffer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodRecoveryOffer] and returns the inserted row.
  ///
  /// The returned [FoodRecoveryOffer] will have its `id` field set.
  Future<FoodRecoveryOffer> insertRow(
    _is.DatabaseSession session,
    FoodRecoveryOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodRecoveryOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodRecoveryOffer]s in the list and returns the resulting rows.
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
  /// The returned [FoodRecoveryOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryOffer>> upsert(
    _is.DatabaseSession session,
    List<FoodRecoveryOffer> rows, {
    required _is.ColumnSelections<FoodRecoveryOfferTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodRecoveryOffer>(
      rows,
      conflictColumns: conflictColumns(FoodRecoveryOffer.t),
      updateColumns: updateColumns?.call(FoodRecoveryOffer.t),
      updateWhere: updateWhere?.call(FoodRecoveryOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodRecoveryOffer] and returns the resulting row.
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
  /// The returned [FoodRecoveryOffer] will have its `id` field set.
  Future<FoodRecoveryOffer?> upsertRow(
    _is.DatabaseSession session,
    FoodRecoveryOffer row, {
    required _is.ColumnSelections<FoodRecoveryOfferTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodRecoveryOffer>(
      row,
      conflictColumns: conflictColumns(FoodRecoveryOffer.t),
      updateColumns: updateColumns?.call(FoodRecoveryOffer.t),
      updateWhere: updateWhere?.call(FoodRecoveryOffer.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryOffer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryOffer>> update(
    _is.DatabaseSession session,
    List<FoodRecoveryOffer> rows, {
    _is.ColumnSelections<FoodRecoveryOfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodRecoveryOffer>(
      rows,
      columns: columns?.call(FoodRecoveryOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodRecoveryOffer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodRecoveryOffer> updateRow(
    _is.DatabaseSession session,
    FoodRecoveryOffer row, {
    _is.ColumnSelections<FoodRecoveryOfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodRecoveryOffer>(
      row,
      columns: columns?.call(FoodRecoveryOffer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodRecoveryOffer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodRecoveryOffer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodRecoveryOfferUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodRecoveryOffer>(
      id,
      columnValues: columnValues(FoodRecoveryOffer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryOffer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryOffer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodRecoveryOfferUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodRecoveryOfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodRecoveryOffer>(
      columnValues: columnValues(FoodRecoveryOffer.t.updateTable),
      where: where(FoodRecoveryOffer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodRecoveryOffer]s in the list and returns the deleted rows.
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
  Future<List<FoodRecoveryOffer>> delete(
    _is.DatabaseSession session,
    List<FoodRecoveryOffer> rows, {
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodRecoveryOffer>(
      rows,
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodRecoveryOffer].
  Future<FoodRecoveryOffer> deleteRow(
    _is.DatabaseSession session,
    FoodRecoveryOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodRecoveryOffer>(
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
  Future<List<FoodRecoveryOffer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryOfferTable> where,
    _is.OrderByBuilder<FoodRecoveryOfferTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodRecoveryOffer>(
      where: where(FoodRecoveryOffer.t),
      orderBy: orderBy?.call(FoodRecoveryOffer.t),
      orderByList: orderByList?.call(FoodRecoveryOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryOfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodRecoveryOffer>(
      where: where?.call(FoodRecoveryOffer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodRecoveryOffer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryOfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodRecoveryOffer>(
      where: where(FoodRecoveryOffer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
