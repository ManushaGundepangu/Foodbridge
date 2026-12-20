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
import '../foodbridge/recipient_food_request_status.dart' as _i5rmzehs;

abstract class RecipientFoodRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RecipientFoodRequest._({
    this.id,
    required this.donationId,
    this.recipientProfileId,
    this.assignedVolunteerProfileId,
    required this.requestedQuantity,
    required this.quantityUnit,
    this.message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    this.deliveryOtp,
    int? deliveryOtpAttempts,
    this.pendingRequestKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i5rmzehs.RecipientFoodRequestStatus.pending,
       deliveryOtpAttempts = deliveryOtpAttempts ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RecipientFoodRequest({
    int? id,
    required int donationId,
    int? recipientProfileId,
    int? assignedVolunteerProfileId,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    String? deliveryOtp,
    int? deliveryOtpAttempts,
    String? pendingRequestKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RecipientFoodRequestImpl;

  factory RecipientFoodRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecipientFoodRequest(
      id: jsonSerialization['id'] as int?,
      donationId: jsonSerialization['donationId'] as int,
      recipientProfileId: jsonSerialization['recipientProfileId'] as int?,
      assignedVolunteerProfileId:
          jsonSerialization['assignedVolunteerProfileId'] as int?,
      requestedQuantity: (jsonSerialization['requestedQuantity'] as num)
          .toDouble(),
      quantityUnit: _i267hhdk.FoodQuantityUnit.fromJson(
        (jsonSerialization['quantityUnit'] as String),
      ),
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i5rmzehs.RecipientFoodRequestStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      deliveryOtp: jsonSerialization['deliveryOtp'] as String?,
      deliveryOtpAttempts: jsonSerialization['deliveryOtpAttempts'] as int?,
      pendingRequestKey: jsonSerialization['pendingRequestKey'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RecipientFoodRequestTable();

  static const db = RecipientFoodRequestRepository._();

  @override
  int? id;

  int donationId;

  /// Ownership is always derived from the authenticated user's profile.
  int? recipientProfileId;

  int? assignedVolunteerProfileId;

  double requestedQuantity;

  _i267hhdk.FoodQuantityUnit quantityUnit;

  String? message;

  _i5rmzehs.RecipientFoodRequestStatus status;

  String? deliveryOtp;

  int? deliveryOtpAttempts;

  /// Non-null only while pending, enforcing one pending request per recipient/donation.
  String? pendingRequestKey;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecipientFoodRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecipientFoodRequest copyWith({
    int? id,
    int? donationId,
    int? recipientProfileId,
    int? assignedVolunteerProfileId,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    String? deliveryOtp,
    int? deliveryOtpAttempts,
    String? pendingRequestKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecipientFoodRequest',
      if (id != null) 'id': id,
      'donationId': donationId,
      if (recipientProfileId != null) 'recipientProfileId': recipientProfileId,
      if (assignedVolunteerProfileId != null)
        'assignedVolunteerProfileId': assignedVolunteerProfileId,
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      if (deliveryOtp != null) 'deliveryOtp': deliveryOtp,
      if (deliveryOtpAttempts != null)
        'deliveryOtpAttempts': deliveryOtpAttempts,
      if (pendingRequestKey != null) 'pendingRequestKey': pendingRequestKey,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecipientFoodRequest',
      if (id != null) 'id': id,
      'donationId': donationId,
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit.toJson(),
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RecipientFoodRequestInclude include() {
    return RecipientFoodRequestInclude._();
  }

  static RecipientFoodRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    RecipientFoodRequestInclude? include,
  }) {
    return RecipientFoodRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecipientFoodRequestImpl extends RecipientFoodRequest {
  _RecipientFoodRequestImpl({
    int? id,
    required int donationId,
    int? recipientProfileId,
    int? assignedVolunteerProfileId,
    required double requestedQuantity,
    required _i267hhdk.FoodQuantityUnit quantityUnit,
    String? message,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    String? deliveryOtp,
    int? deliveryOtpAttempts,
    String? pendingRequestKey,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         donationId: donationId,
         recipientProfileId: recipientProfileId,
         assignedVolunteerProfileId: assignedVolunteerProfileId,
         requestedQuantity: requestedQuantity,
         quantityUnit: quantityUnit,
         message: message,
         status: status,
         deliveryOtp: deliveryOtp,
         deliveryOtpAttempts: deliveryOtpAttempts,
         pendingRequestKey: pendingRequestKey,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RecipientFoodRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecipientFoodRequest copyWith({
    Object? id = _Undefined,
    int? donationId,
    Object? recipientProfileId = _Undefined,
    Object? assignedVolunteerProfileId = _Undefined,
    double? requestedQuantity,
    _i267hhdk.FoodQuantityUnit? quantityUnit,
    Object? message = _Undefined,
    _i5rmzehs.RecipientFoodRequestStatus? status,
    Object? deliveryOtp = _Undefined,
    Object? deliveryOtpAttempts = _Undefined,
    Object? pendingRequestKey = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RecipientFoodRequest(
      id: id is int? ? id : this.id,
      donationId: donationId ?? this.donationId,
      recipientProfileId: recipientProfileId is int?
          ? recipientProfileId
          : this.recipientProfileId,
      assignedVolunteerProfileId: assignedVolunteerProfileId is int?
          ? assignedVolunteerProfileId
          : this.assignedVolunteerProfileId,
      requestedQuantity: requestedQuantity ?? this.requestedQuantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      deliveryOtp: deliveryOtp is String? ? deliveryOtp : this.deliveryOtp,
      deliveryOtpAttempts: deliveryOtpAttempts is int?
          ? deliveryOtpAttempts
          : this.deliveryOtpAttempts,
      pendingRequestKey: pendingRequestKey is String?
          ? pendingRequestKey
          : this.pendingRequestKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RecipientFoodRequestUpdateTable
    extends _is.UpdateTable<RecipientFoodRequestTable> {
  RecipientFoodRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> donationId(int value) => _is.ColumnValue(
    table.donationId,
    value,
  );

  _is.ColumnValue<int, int> recipientProfileId(int? value) => _is.ColumnValue(
    table.recipientProfileId,
    value,
  );

  _is.ColumnValue<int, int> assignedVolunteerProfileId(int? value) =>
      _is.ColumnValue(
        table.assignedVolunteerProfileId,
        value,
      );

  _is.ColumnValue<double, double> requestedQuantity(double value) =>
      _is.ColumnValue(
        table.requestedQuantity,
        value,
      );

  _is.ColumnValue<_i267hhdk.FoodQuantityUnit, _i267hhdk.FoodQuantityUnit>
  quantityUnit(_i267hhdk.FoodQuantityUnit value) => _is.ColumnValue(
    table.quantityUnit,
    value,
  );

  _is.ColumnValue<String, String> message(String? value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<
    _i5rmzehs.RecipientFoodRequestStatus,
    _i5rmzehs.RecipientFoodRequestStatus
  >
  status(_i5rmzehs.RecipientFoodRequestStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> deliveryOtp(String? value) => _is.ColumnValue(
    table.deliveryOtp,
    value,
  );

  _is.ColumnValue<int, int> deliveryOtpAttempts(int? value) => _is.ColumnValue(
    table.deliveryOtpAttempts,
    value,
  );

  _is.ColumnValue<String, String> pendingRequestKey(String? value) =>
      _is.ColumnValue(
        table.pendingRequestKey,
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

class RecipientFoodRequestTable extends _is.Table<int?> {
  RecipientFoodRequestTable({super.tableRelation})
    : super(tableName: 'recipient_food_request') {
    updateTable = RecipientFoodRequestUpdateTable(this);
    donationId = _is.ColumnInt(
      'donationId',
      this,
    );
    recipientProfileId = _is.ColumnInt(
      'recipientProfileId',
      this,
    );
    assignedVolunteerProfileId = _is.ColumnInt(
      'assignedVolunteerProfileId',
      this,
    );
    requestedQuantity = _is.ColumnDouble(
      'requestedQuantity',
      this,
    );
    quantityUnit = _is.ColumnEnum(
      'quantityUnit',
      this,
      _is.EnumSerialization.byName,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    deliveryOtp = _is.ColumnString(
      'deliveryOtp',
      this,
    );
    deliveryOtpAttempts = _is.ColumnInt(
      'deliveryOtpAttempts',
      this,
      hasDefault: true,
    );
    pendingRequestKey = _is.ColumnString(
      'pendingRequestKey',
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

  late final RecipientFoodRequestUpdateTable updateTable;

  late final _is.ColumnInt donationId;

  /// Ownership is always derived from the authenticated user's profile.
  late final _is.ColumnInt recipientProfileId;

  late final _is.ColumnInt assignedVolunteerProfileId;

  late final _is.ColumnDouble requestedQuantity;

  late final _is.ColumnEnum<_i267hhdk.FoodQuantityUnit> quantityUnit;

  late final _is.ColumnString message;

  late final _is.ColumnEnum<_i5rmzehs.RecipientFoodRequestStatus> status;

  late final _is.ColumnString deliveryOtp;

  late final _is.ColumnInt deliveryOtpAttempts;

  /// Non-null only while pending, enforcing one pending request per recipient/donation.
  late final _is.ColumnString pendingRequestKey;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    donationId,
    recipientProfileId,
    assignedVolunteerProfileId,
    requestedQuantity,
    quantityUnit,
    message,
    status,
    deliveryOtp,
    deliveryOtpAttempts,
    pendingRequestKey,
    createdAt,
    updatedAt,
  ];
}

class RecipientFoodRequestInclude extends _is.IncludeObject {
  RecipientFoodRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecipientFoodRequest.t;
}

class RecipientFoodRequestIncludeList extends _is.IncludeList {
  RecipientFoodRequestIncludeList._({
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecipientFoodRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecipientFoodRequest.t;
}

class RecipientFoodRequestRepository {
  const RecipientFoodRequestRepository._();

  /// Returns a list of [RecipientFoodRequest]s matching the given query parameters.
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
  Future<List<RecipientFoodRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecipientFoodRequest>(
      where: where?.call(RecipientFoodRequest.t),
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecipientFoodRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecipientFoodRequest.t`.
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
  _ida.Stream<List<RecipientFoodRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecipientFoodRequest>(
      where: where?.call(RecipientFoodRequest.t),
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecipientFoodRequest] matching the given query parameters.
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
  Future<RecipientFoodRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecipientFoodRequest>(
      where: where?.call(RecipientFoodRequest.t),
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecipientFoodRequest] by its [id] or null if no such row exists.
  Future<RecipientFoodRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecipientFoodRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecipientFoodRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RecipientFoodRequest]s will have their `id` fields set.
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
  Future<List<RecipientFoodRequest>> insert(
    _is.DatabaseSession session,
    List<RecipientFoodRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecipientFoodRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecipientFoodRequest] and returns the inserted row.
  ///
  /// The returned [RecipientFoodRequest] will have its `id` field set.
  Future<RecipientFoodRequest> insertRow(
    _is.DatabaseSession session,
    RecipientFoodRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecipientFoodRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecipientFoodRequest]s in the list and returns the resulting rows.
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
  /// The returned [RecipientFoodRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecipientFoodRequest>> upsert(
    _is.DatabaseSession session,
    List<RecipientFoodRequest> rows, {
    required _is.ColumnSelections<RecipientFoodRequestTable> conflictColumns,
    _is.ColumnSelections<RecipientFoodRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecipientFoodRequest>(
      rows,
      conflictColumns: conflictColumns(RecipientFoodRequest.t),
      updateColumns: updateColumns?.call(RecipientFoodRequest.t),
      updateWhere: updateWhere?.call(RecipientFoodRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecipientFoodRequest] and returns the resulting row.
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
  /// The returned [RecipientFoodRequest] will have its `id` field set.
  Future<RecipientFoodRequest?> upsertRow(
    _is.DatabaseSession session,
    RecipientFoodRequest row, {
    required _is.ColumnSelections<RecipientFoodRequestTable> conflictColumns,
    _is.ColumnSelections<RecipientFoodRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecipientFoodRequest>(
      row,
      conflictColumns: conflictColumns(RecipientFoodRequest.t),
      updateColumns: updateColumns?.call(RecipientFoodRequest.t),
      updateWhere: updateWhere?.call(RecipientFoodRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecipientFoodRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecipientFoodRequest>> update(
    _is.DatabaseSession session,
    List<RecipientFoodRequest> rows, {
    _is.ColumnSelections<RecipientFoodRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecipientFoodRequest>(
      rows,
      columns: columns?.call(RecipientFoodRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecipientFoodRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecipientFoodRequest> updateRow(
    _is.DatabaseSession session,
    RecipientFoodRequest row, {
    _is.ColumnSelections<RecipientFoodRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecipientFoodRequest>(
      row,
      columns: columns?.call(RecipientFoodRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecipientFoodRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecipientFoodRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecipientFoodRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecipientFoodRequest>(
      id,
      columnValues: columnValues(RecipientFoodRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecipientFoodRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecipientFoodRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecipientFoodRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecipientFoodRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecipientFoodRequest>(
      columnValues: columnValues(RecipientFoodRequest.t.updateTable),
      where: where(RecipientFoodRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecipientFoodRequest]s in the list and returns the deleted rows.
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
  Future<List<RecipientFoodRequest>> delete(
    _is.DatabaseSession session,
    List<RecipientFoodRequest> rows, {
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecipientFoodRequest>(
      rows,
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecipientFoodRequest].
  Future<RecipientFoodRequest> deleteRow(
    _is.DatabaseSession session,
    RecipientFoodRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecipientFoodRequest>(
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
  Future<List<RecipientFoodRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecipientFoodRequestTable> where,
    _is.OrderByBuilder<RecipientFoodRequestTable>? orderBy,
    _is.OrderByListBuilder<RecipientFoodRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecipientFoodRequest>(
      where: where(RecipientFoodRequest.t),
      orderBy: orderBy?.call(RecipientFoodRequest.t),
      orderByList: orderByList?.call(RecipientFoodRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecipientFoodRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecipientFoodRequest>(
      where: where?.call(RecipientFoodRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecipientFoodRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecipientFoodRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecipientFoodRequest>(
      where: where(RecipientFoodRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
