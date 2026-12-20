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
import '../foodbridge/food_quantity_unit.dart' as _i267hhdk;
import '../foodbridge/food_recovery_case_status.dart' as _idm346en;
import '../foodbridge/food_recovery_outcome.dart' as _ikawurae;
import '../foodbridge/food_recovery_safety_assessment.dart' as _iijzkgxq;

abstract class FoodRecoveryCase
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FoodRecoveryCase._({
    this.id,
    required this.reportId,
    required this.quantity,
    required this.quantityUnit,
    required this.safetyAssessment,
    required this.suitabilityNotes,
    required this.collectionAddress,
    this.collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    this.finalOutcome,
    this.finalOutcomeNotes,
    this.createdByAuthUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _idm346en.FoodRecoveryCaseStatus.awaitingOffers,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory FoodRecoveryCase({
    int? id,
    required int reportId,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    _is.UuidValue? createdByAuthUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FoodRecoveryCaseImpl;

  factory FoodRecoveryCase.fromJson(Map<String, dynamic> jsonSerialization) {
    return FoodRecoveryCase(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      safetyAssessment: _iijzkgxq.FoodRecoverySafetyAssessment.fromJson(
        (jsonSerialization['safetyAssessment'] as String),
      ),
      suitabilityNotes: jsonSerialization['suitabilityNotes'] as String,
      collectionAddress: jsonSerialization['collectionAddress'] as String,
      collectionInstructions:
          jsonSerialization['collectionInstructions'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _idm346en.FoodRecoveryCaseStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      finalOutcome: jsonSerialization['finalOutcome'] == null
          ? null
          : _ikawurae.FoodRecoveryOutcome.fromJson(
              (jsonSerialization['finalOutcome'] as String),
            ),
      finalOutcomeNotes: jsonSerialization['finalOutcomeNotes'] as String?,
      createdByAuthUserId: jsonSerialization['createdByAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['createdByAuthUserId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = FoodRecoveryCaseTable();

  static const db = FoodRecoveryCaseRepository._();

  @override
  int? id;

  int reportId;

  double quantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment;

  String suitabilityNotes;

  String collectionAddress;

  String? collectionInstructions;

  _idm346en.FoodRecoveryCaseStatus status;

  _ikawurae.FoodRecoveryOutcome? finalOutcome;

  String? finalOutcomeNotes;

  _is.UuidValue? createdByAuthUserId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FoodRecoveryCase]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FoodRecoveryCase copyWith({
    int? id,
    int? reportId,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    _is.UuidValue? createdByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FoodRecoveryCase',
      if (id != null) 'id': id,
      'reportId': reportId,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (finalOutcome != null) 'finalOutcome': finalOutcome?.toJson(),
      if (finalOutcomeNotes != null) 'finalOutcomeNotes': finalOutcomeNotes,
      if (createdByAuthUserId != null)
        'createdByAuthUserId': createdByAuthUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FoodRecoveryCase',
      if (id != null) 'id': id,
      'reportId': reportId,
      'quantity': quantity,
      'quantityUnit': quantityUnit.toJson(),
      'safetyAssessment': safetyAssessment.toJson(),
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      if (collectionInstructions != null)
        'collectionInstructions': collectionInstructions,
      'status': status.toJson(),
      if (finalOutcome != null) 'finalOutcome': finalOutcome?.toJson(),
      if (finalOutcomeNotes != null) 'finalOutcomeNotes': finalOutcomeNotes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FoodRecoveryCaseInclude include() {
    return FoodRecoveryCaseInclude._();
  }

  static FoodRecoveryCaseIncludeList includeList({
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    FoodRecoveryCaseInclude? include,
  }) {
    return FoodRecoveryCaseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FoodRecoveryCaseImpl extends FoodRecoveryCase {
  _FoodRecoveryCaseImpl({
    int? id,
    required int reportId,
    required double quantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    required _iijzkgxq.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    String? collectionInstructions,
    _idm346en.FoodRecoveryCaseStatus? status,
    _ikawurae.FoodRecoveryOutcome? finalOutcome,
    String? finalOutcomeNotes,
    _is.UuidValue? createdByAuthUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         reportId: reportId,
         quantity: quantity,
         quantityUnit: quantityUnit,
         safetyAssessment: safetyAssessment,
         suitabilityNotes: suitabilityNotes,
         collectionAddress: collectionAddress,
         collectionInstructions: collectionInstructions,
         status: status,
         finalOutcome: finalOutcome,
         finalOutcomeNotes: finalOutcomeNotes,
         createdByAuthUserId: createdByAuthUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [FoodRecoveryCase]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FoodRecoveryCase copyWith({
    Object? id = _Undefined,
    int? reportId,
    double? quantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    _iijzkgxq.FoodRecoverySafetyAssessment? safetyAssessment,
    String? suitabilityNotes,
    String? collectionAddress,
    Object? collectionInstructions = _Undefined,
    _idm346en.FoodRecoveryCaseStatus? status,
    Object? finalOutcome = _Undefined,
    Object? finalOutcomeNotes = _Undefined,
    _is.UuidValue? createdByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FoodRecoveryCase(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      safetyAssessment: safetyAssessment ?? this.safetyAssessment,
      suitabilityNotes: suitabilityNotes ?? this.suitabilityNotes,
      collectionAddress: collectionAddress ?? this.collectionAddress,
      collectionInstructions: collectionInstructions is String?
          ? collectionInstructions
          : this.collectionInstructions,
      status: status ?? this.status,
      finalOutcome: finalOutcome is _ikawurae.FoodRecoveryOutcome?
          ? finalOutcome
          : this.finalOutcome,
      finalOutcomeNotes: finalOutcomeNotes is String?
          ? finalOutcomeNotes
          : this.finalOutcomeNotes,
      createdByAuthUserId: createdByAuthUserId is _is.UndefinedSentinel
          ? this.createdByAuthUserId
          : createdByAuthUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FoodRecoveryCaseUpdateTable
    extends _is.UpdateTable<FoodRecoveryCaseTable> {
  FoodRecoveryCaseUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<double, double> quantity(double value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<_i267hhdk.FoodQuantityUnit, _i267hhdk.FoodQuantityUnit>
  quantityUnit(_i267hhdk.FoodQuantityUnit value) => _is.ColumnValue(
    table.quantityUnit,
    value,
  );

  _is.ColumnValue<
    _iijzkgxq.FoodRecoverySafetyAssessment,
    _iijzkgxq.FoodRecoverySafetyAssessment
  >
  safetyAssessment(_iijzkgxq.FoodRecoverySafetyAssessment value) =>
      _is.ColumnValue(
        table.safetyAssessment,
        value,
      );

  _is.ColumnValue<String, String> suitabilityNotes(String value) =>
      _is.ColumnValue(
        table.suitabilityNotes,
        value,
      );

  _is.ColumnValue<String, String> collectionAddress(String value) =>
      _is.ColumnValue(
        table.collectionAddress,
        value,
      );

  _is.ColumnValue<String, String> collectionInstructions(String? value) =>
      _is.ColumnValue(
        table.collectionInstructions,
        value,
      );

  _is.ColumnValue<
    _idm346en.FoodRecoveryCaseStatus,
    _idm346en.FoodRecoveryCaseStatus
  >
  status(_idm346en.FoodRecoveryCaseStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_ikawurae.FoodRecoveryOutcome, _ikawurae.FoodRecoveryOutcome>
  finalOutcome(_ikawurae.FoodRecoveryOutcome? value) => _is.ColumnValue(
    table.finalOutcome,
    value,
  );

  _is.ColumnValue<String, String> finalOutcomeNotes(String? value) =>
      _is.ColumnValue(
        table.finalOutcomeNotes,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> createdByAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.createdByAuthUserId,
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

class FoodRecoveryCaseTable extends _is.Table<int?> {
  FoodRecoveryCaseTable({super.tableRelation})
    : super(tableName: 'food_recovery_case') {
    updateTable = FoodRecoveryCaseUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    quantity = _is.ColumnDouble(
      'quantity',
      this,
    );
    quantityUnit = _is.ColumnEnum(
      'quantityUnit',
      this,
      _is.EnumSerialization.byName,
    );
    safetyAssessment = _is.ColumnEnum(
      'safetyAssessment',
      this,
      _is.EnumSerialization.byName,
    );
    suitabilityNotes = _is.ColumnString(
      'suitabilityNotes',
      this,
    );
    collectionAddress = _is.ColumnString(
      'collectionAddress',
      this,
    );
    collectionInstructions = _is.ColumnString(
      'collectionInstructions',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    finalOutcome = _is.ColumnEnum(
      'finalOutcome',
      this,
      _is.EnumSerialization.byName,
    );
    finalOutcomeNotes = _is.ColumnString(
      'finalOutcomeNotes',
      this,
    );
    createdByAuthUserId = _is.ColumnUuid(
      'createdByAuthUserId',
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

  late final FoodRecoveryCaseUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  late final _is.ColumnDouble quantity;

  late final _is.ColumnEnum<_i267hhdk.FoodQuantityUnit> quantityUnit;

  late final _is.ColumnEnum<_iijzkgxq.FoodRecoverySafetyAssessment>
  safetyAssessment;

  late final _is.ColumnString suitabilityNotes;

  late final _is.ColumnString collectionAddress;

  late final _is.ColumnString collectionInstructions;

  late final _is.ColumnEnum<_idm346en.FoodRecoveryCaseStatus> status;

  late final _is.ColumnEnum<_ikawurae.FoodRecoveryOutcome> finalOutcome;

  late final _is.ColumnString finalOutcomeNotes;

  late final _is.ColumnUuid createdByAuthUserId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    quantity,
    quantityUnit,
    safetyAssessment,
    suitabilityNotes,
    collectionAddress,
    collectionInstructions,
    status,
    finalOutcome,
    finalOutcomeNotes,
    createdByAuthUserId,
    createdAt,
    updatedAt,
  ];
}

class FoodRecoveryCaseInclude extends _is.IncludeObject {
  FoodRecoveryCaseInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FoodRecoveryCase.t;
}

class FoodRecoveryCaseIncludeList extends _is.IncludeList {
  FoodRecoveryCaseIncludeList._({
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FoodRecoveryCase.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FoodRecoveryCase.t;
}

class FoodRecoveryCaseRepository {
  const FoodRecoveryCaseRepository._();

  /// Returns a list of [FoodRecoveryCase]s matching the given query parameters.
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
  Future<List<FoodRecoveryCase>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FoodRecoveryCase>(
      where: where?.call(FoodRecoveryCase.t),
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FoodRecoveryCase]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FoodRecoveryCase.t`.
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
  _ida.Stream<List<FoodRecoveryCase>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FoodRecoveryCase>(
      where: where?.call(FoodRecoveryCase.t),
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FoodRecoveryCase] matching the given query parameters.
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
  Future<FoodRecoveryCase?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FoodRecoveryCase>(
      where: where?.call(FoodRecoveryCase.t),
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FoodRecoveryCase] by its [id] or null if no such row exists.
  Future<FoodRecoveryCase?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FoodRecoveryCase>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FoodRecoveryCase]s in the list and returns the inserted rows.
  ///
  /// The returned [FoodRecoveryCase]s will have their `id` fields set.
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
  Future<List<FoodRecoveryCase>> insert(
    _is.DatabaseSession session,
    List<FoodRecoveryCase> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FoodRecoveryCase>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FoodRecoveryCase] and returns the inserted row.
  ///
  /// The returned [FoodRecoveryCase] will have its `id` field set.
  Future<FoodRecoveryCase> insertRow(
    _is.DatabaseSession session,
    FoodRecoveryCase row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FoodRecoveryCase>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FoodRecoveryCase]s in the list and returns the resulting rows.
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
  /// The returned [FoodRecoveryCase]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryCase>> upsert(
    _is.DatabaseSession session,
    List<FoodRecoveryCase> rows, {
    required _is.ColumnSelections<FoodRecoveryCaseTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryCaseTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FoodRecoveryCase>(
      rows,
      conflictColumns: conflictColumns(FoodRecoveryCase.t),
      updateColumns: updateColumns?.call(FoodRecoveryCase.t),
      updateWhere: updateWhere?.call(FoodRecoveryCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FoodRecoveryCase] and returns the resulting row.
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
  /// The returned [FoodRecoveryCase] will have its `id` field set.
  Future<FoodRecoveryCase?> upsertRow(
    _is.DatabaseSession session,
    FoodRecoveryCase row, {
    required _is.ColumnSelections<FoodRecoveryCaseTable> conflictColumns,
    _is.ColumnSelections<FoodRecoveryCaseTable>? updateColumns,
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FoodRecoveryCase>(
      row,
      conflictColumns: conflictColumns(FoodRecoveryCase.t),
      updateColumns: updateColumns?.call(FoodRecoveryCase.t),
      updateWhere: updateWhere?.call(FoodRecoveryCase.t),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryCase]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryCase>> update(
    _is.DatabaseSession session,
    List<FoodRecoveryCase> rows, {
    _is.ColumnSelections<FoodRecoveryCaseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FoodRecoveryCase>(
      rows,
      columns: columns?.call(FoodRecoveryCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FoodRecoveryCase]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FoodRecoveryCase> updateRow(
    _is.DatabaseSession session,
    FoodRecoveryCase row, {
    _is.ColumnSelections<FoodRecoveryCaseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FoodRecoveryCase>(
      row,
      columns: columns?.call(FoodRecoveryCase.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FoodRecoveryCase] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FoodRecoveryCase?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FoodRecoveryCaseUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FoodRecoveryCase>(
      id,
      columnValues: columnValues(FoodRecoveryCase.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FoodRecoveryCase]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FoodRecoveryCase>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FoodRecoveryCaseUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FoodRecoveryCaseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FoodRecoveryCase>(
      columnValues: columnValues(FoodRecoveryCase.t.updateTable),
      where: where(FoodRecoveryCase.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FoodRecoveryCase]s in the list and returns the deleted rows.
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
  Future<List<FoodRecoveryCase>> delete(
    _is.DatabaseSession session,
    List<FoodRecoveryCase> rows, {
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FoodRecoveryCase>(
      rows,
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FoodRecoveryCase].
  Future<FoodRecoveryCase> deleteRow(
    _is.DatabaseSession session,
    FoodRecoveryCase row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FoodRecoveryCase>(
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
  Future<List<FoodRecoveryCase>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryCaseTable> where,
    _is.OrderByBuilder<FoodRecoveryCaseTable>? orderBy,
    _is.OrderByListBuilder<FoodRecoveryCaseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FoodRecoveryCase>(
      where: where(FoodRecoveryCase.t),
      orderBy: orderBy?.call(FoodRecoveryCase.t),
      orderByList: orderByList?.call(FoodRecoveryCase.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FoodRecoveryCaseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FoodRecoveryCase>(
      where: where?.call(FoodRecoveryCase.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FoodRecoveryCase] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FoodRecoveryCaseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FoodRecoveryCase>(
      where: where(FoodRecoveryCase.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
