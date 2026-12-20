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
import '../foodbridge/food_rejection_reason.dart' as _i0uh972n;
import '../foodbridge/food_rejection_report_status.dart' as _ipyi3fh0;

abstract class FoodRejectionReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodRejectionReport._({
    this.id,
    required this.recipientFoodRequestId,
    required this.donationId,
    this.recipientProfileId,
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
    int? recipientProfileId,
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
      recipientProfileId: jsonSerialization['recipientProfileId'] as int?,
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = FoodRejectionReportTable();

  static const db = FoodRejectionReportRepository._();

  @override
  int? id;

  int recipientFoodRequestId;

  int donationId;

  /// Ownership is always derived from the authenticated recipient profile.
  int? recipientProfileId;

  _i0uh972n.FoodRejectionReason reason;

  String description;

  String? photoReference;

  _ipyi3fh0.FoodRejectionReportStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodRejectionReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodRejectionReport copyWith({
    int? id,
    int? recipientFoodRequestId,
    int? donationId,
    int? recipientProfileId,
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
      if (recipientProfileId != null) 'recipientProfileId': recipientProfileId,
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

  static FoodRejectionReportInclude include() {
    return FoodRejectionReportInclude._();
  }

  static FoodRejectionReportIncludeList includeList({
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    FoodRejectionReportInclude? include,
  }) {
    return FoodRejectionReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRejectionReportImpl extends FoodRejectionReport {
  _FoodRejectionReportImpl({
    int? id,
    required int recipientFoodRequestId,
    required int donationId,
    int? recipientProfileId,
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
         recipientProfileId: recipientProfileId,
         reason: reason,
         description: description,
         photoReference: photoReference,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRejectionReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodRejectionReport copyWith({
    Object? id = _Undefined,
    int? recipientFoodRequestId,
    int? donationId,
    Object? recipientProfileId = _Undefined,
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
      recipientProfileId: recipientProfileId is int?
          ? recipientProfileId
          : this.recipientProfileId,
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

class FoodRejectionReportUpdateTable
    extends _is.UpdateTable<FoodRejectionReportTable> {
  FoodRejectionReportUpdateTable(super.table);

  _is.ColumnValue<int, int> recipientFoodRequestId(int value) =>
      _is.ColumnValue(
        table.recipientFoodRequestId,
        value,
      );

  _is.ColumnValue<int, int> donationId(int value) => _is.ColumnValue(
    table.donationId,
    value,
  );

  _is.ColumnValue<int, int> recipientProfileId(int? value) => _is.ColumnValue(
    table.recipientProfileId,
    value,
  );

  _is.ColumnValue<_i0uh972n.FoodRejectionReason, _i0uh972n.FoodRejectionReason>
  reason(_i0uh972n.FoodRejectionReason value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> photoReference(String? value) =>
      _is.ColumnValue(
        table.photoReference,
        value,
      );

  _is.ColumnValue<
    _ipyi3fh0.FoodRejectionReportStatus,
    _ipyi3fh0.FoodRejectionReportStatus
  >
  status(_ipyi3fh0.FoodRejectionReportStatus value) => _is.ColumnValue(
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

class FoodRejectionReportTable extends _is.Table<int?> {
  FoodRejectionReportTable({super.tableRelation})
    : super(tableName: 'food_rejection_report') {
    updateTable = FoodRejectionReportUpdateTable(this);
    recipientFoodRequestId = _is.ColumnInt(
      'recipientFoodRequestId',
      this,
    );
    donationId = _is.ColumnInt(
      'donationId',
      this,
    );
    recipientProfileId = _is.ColumnInt(
      'recipientProfileId',
      this,
    );
    reason = _is.ColumnEnum(
      'reason',
      this,
      _is.EnumSerialization.byName,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    photoReference = _is.ColumnString(
      'photoReference',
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

  late final FoodRejectionReportUpdateTable updateTable;

  late final _is.ColumnInt recipientFoodRequestId;

  late final _is.ColumnInt donationId;

  /// Ownership is always derived from the authenticated recipient profile.
  late final _is.ColumnInt recipientProfileId;

  late final _is.ColumnEnum<_i0uh972n.FoodRejectionReason> reason;

  late final _is.ColumnString description;

  late final _is.ColumnString photoReference;

  late final _is.ColumnEnum<_ipyi3fh0.FoodRejectionReportStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    recipientFoodRequestId,
    donationId,
    recipientProfileId,
    reason,
    description,
    photoReference,
    status,
    createdAt,
    updatedAt,
  ];
}

class FoodRejectionReportInclude extends _is.IncludeObject {
  FoodRejectionReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodRejectionReport.t;
}

class FoodRejectionReportIncludeList extends _is.IncludeList {
  FoodRejectionReportIncludeList._({
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodRejectionReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodRejectionReport.t;
}

class FoodRejectionReportRepository {
  const FoodRejectionReportRepository._();

  /// Returns a list of [FoodRejectionReport]s matching the given query parameters.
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
  Future<List<FoodRejectionReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodRejectionReport>(
      where: where?.call(FoodRejectionReport.t),
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodRejectionReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodRejectionReport.t`.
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
  _ida.Stream<List<FoodRejectionReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodRejectionReport>(
      where: where?.call(FoodRejectionReport.t),
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodRejectionReport] matching the given query parameters.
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
  Future<FoodRejectionReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodRejectionReport>(
      where: where?.call(FoodRejectionReport.t),
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodRejectionReport] by its [id] or null if no such row exists.
  Future<FoodRejectionReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodRejectionReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodRejectionReport]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodRejectionReport]s will have their `id` fields set.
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
  Future<List<FoodRejectionReport>> insert(
    _is.DatabaseSession session,
    List<FoodRejectionReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodRejectionReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodRejectionReport] and returns the inserted row.
  ///
  /// The returned [FoodRejectionReport] will have its `id` field set.
  Future<FoodRejectionReport> insertRow(
    _is.DatabaseSession session,
    FoodRejectionReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodRejectionReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodRejectionReport]s in the list and returns the resulting rows.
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
  /// The returned [FoodRejectionReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRejectionReport>> upsert(
    _is.DatabaseSession session,
    List<FoodRejectionReport> rows, {
    required _is.ColumnSelections<FoodRejectionReportTable> conflictColumns,
    _is.ColumnSelections<FoodRejectionReportTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodRejectionReport>(
      rows,
      conflictColumns: conflictColumns(FoodRejectionReport.t),
      updateColumns: updateColumns?.call(FoodRejectionReport.t),
      updateWhere: updateWhere?.call(FoodRejectionReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodRejectionReport] and returns the resulting row.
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
  /// The returned [FoodRejectionReport] will have its `id` field set.
  Future<FoodRejectionReport?> upsertRow(
    _is.DatabaseSession session,
    FoodRejectionReport row, {
    required _is.ColumnSelections<FoodRejectionReportTable> conflictColumns,
    _is.ColumnSelections<FoodRejectionReportTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodRejectionReport>(
      row,
      conflictColumns: conflictColumns(FoodRejectionReport.t),
      updateColumns: updateColumns?.call(FoodRejectionReport.t),
      updateWhere: updateWhere?.call(FoodRejectionReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRejectionReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRejectionReport>> update(
    _is.DatabaseSession session,
    List<FoodRejectionReport> rows, {
    _is.ColumnSelections<FoodRejectionReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodRejectionReport>(
      rows,
      columns: columns?.call(FoodRejectionReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodRejectionReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodRejectionReport> updateRow(
    _is.DatabaseSession session,
    FoodRejectionReport row, {
    _is.ColumnSelections<FoodRejectionReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodRejectionReport>(
      row,
      columns: columns?.call(FoodRejectionReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodRejectionReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodRejectionReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodRejectionReportUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodRejectionReport>(
      id,
      columnValues: columnValues(FoodRejectionReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRejectionReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRejectionReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodRejectionReportUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodRejectionReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodRejectionReport>(
      columnValues: columnValues(FoodRejectionReport.t.updateTable),
      where: where(FoodRejectionReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodRejectionReport]s in the list and returns the deleted rows.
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
  Future<List<FoodRejectionReport>> delete(
    _is.DatabaseSession session,
    List<FoodRejectionReport> rows, {
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodRejectionReport>(
      rows,
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodRejectionReport].
  Future<FoodRejectionReport> deleteRow(
    _is.DatabaseSession session,
    FoodRejectionReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodRejectionReport>(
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
  Future<List<FoodRejectionReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRejectionReportTable> where,
    _is.OrderByBuilder<FoodRejectionReportTable>? orderBy,
    _is.OrderByListBuilder<FoodRejectionReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodRejectionReport>(
      where: where(FoodRejectionReport.t),
      orderBy: orderBy?.call(FoodRejectionReport.t),
      orderByList: orderByList?.call(FoodRejectionReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRejectionReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodRejectionReport>(
      where: where?.call(FoodRejectionReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodRejectionReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRejectionReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodRejectionReport>(
      where: where(FoodRejectionReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
