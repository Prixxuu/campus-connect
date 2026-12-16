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

abstract class CampusIssue
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusIssue._({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.createdAt,
  });

  factory CampusIssue({
    int? id,
    required String title,
    required String description,
    required String category,
    required String status,
    required DateTime createdAt,
  }) = _CampusIssueImpl;

  factory CampusIssue.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusIssue(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CampusIssueTable();

  static const db = CampusIssueRepository._();

  @override
  int? id;

  String title;

  String description;

  String category;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusIssue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusIssue copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusIssue',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusIssue',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static CampusIssueInclude include() {
    return CampusIssueInclude._();
  }

  static CampusIssueIncludeList includeList({
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    CampusIssueInclude? include,
  }) {
    return CampusIssueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusIssueImpl extends CampusIssue {
  _CampusIssueImpl({
    int? id,
    required String title,
    required String description,
    required String category,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         description: description,
         category: category,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusIssue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusIssue copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    String? category,
    String? status,
    DateTime? createdAt,
  }) {
    return CampusIssue(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CampusIssueUpdateTable extends _is.UpdateTable<CampusIssueTable> {
  CampusIssueUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CampusIssueTable extends _is.Table<int?> {
  CampusIssueTable({super.tableRelation}) : super(tableName: 'campus_issue') {
    updateTable = CampusIssueUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CampusIssueUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString category;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    description,
    category,
    status,
    createdAt,
  ];
}

class CampusIssueInclude extends _is.IncludeObject {
  CampusIssueInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusIssue.t;
}

class CampusIssueIncludeList extends _is.IncludeList {
  CampusIssueIncludeList._({
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusIssue.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusIssue.t;
}

class CampusIssueRepository {
  const CampusIssueRepository._();

  /// Returns a list of [CampusIssue]s matching the given query parameters.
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
  Future<List<CampusIssue>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusIssue>(
      where: where?.call(CampusIssue.t),
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusIssue]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusIssue.t`.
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
  _ida.Stream<List<CampusIssue>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusIssue>(
      where: where?.call(CampusIssue.t),
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusIssue] matching the given query parameters.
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
  Future<CampusIssue?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusIssue>(
      where: where?.call(CampusIssue.t),
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusIssue] by its [id] or null if no such row exists.
  Future<CampusIssue?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusIssue>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusIssue]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusIssue]s will have their `id` fields set.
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
  Future<List<CampusIssue>> insert(
    _is.DatabaseSession session,
    List<CampusIssue> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusIssue>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusIssue] and returns the inserted row.
  ///
  /// The returned [CampusIssue] will have its `id` field set.
  Future<CampusIssue> insertRow(
    _is.DatabaseSession session,
    CampusIssue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusIssue>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusIssue]s in the list and returns the resulting rows.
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
  /// The returned [CampusIssue]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusIssue>> upsert(
    _is.DatabaseSession session,
    List<CampusIssue> rows, {
    required _is.ColumnSelections<CampusIssueTable> conflictColumns,
    _is.ColumnSelections<CampusIssueTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusIssueTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusIssue>(
      rows,
      conflictColumns: conflictColumns(CampusIssue.t),
      updateColumns: updateColumns?.call(CampusIssue.t),
      updateWhere: updateWhere?.call(CampusIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusIssue] and returns the resulting row.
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
  /// The returned [CampusIssue] will have its `id` field set.
  Future<CampusIssue?> upsertRow(
    _is.DatabaseSession session,
    CampusIssue row, {
    required _is.ColumnSelections<CampusIssueTable> conflictColumns,
    _is.ColumnSelections<CampusIssueTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusIssueTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusIssue>(
      row,
      conflictColumns: conflictColumns(CampusIssue.t),
      updateColumns: updateColumns?.call(CampusIssue.t),
      updateWhere: updateWhere?.call(CampusIssue.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusIssue]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusIssue>> update(
    _is.DatabaseSession session,
    List<CampusIssue> rows, {
    _is.ColumnSelections<CampusIssueTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusIssue>(
      rows,
      columns: columns?.call(CampusIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusIssue]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusIssue> updateRow(
    _is.DatabaseSession session,
    CampusIssue row, {
    _is.ColumnSelections<CampusIssueTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusIssue>(
      row,
      columns: columns?.call(CampusIssue.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusIssue] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusIssue?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusIssueUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusIssue>(
      id,
      columnValues: columnValues(CampusIssue.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusIssue]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusIssue>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusIssueUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusIssueTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusIssue>(
      columnValues: columnValues(CampusIssue.t.updateTable),
      where: where(CampusIssue.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusIssue]s in the list and returns the deleted rows.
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
  Future<List<CampusIssue>> delete(
    _is.DatabaseSession session,
    List<CampusIssue> rows, {
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusIssue>(
      rows,
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusIssue].
  Future<CampusIssue> deleteRow(
    _is.DatabaseSession session,
    CampusIssue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusIssue>(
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
  Future<List<CampusIssue>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusIssueTable> where,
    _is.OrderByBuilder<CampusIssueTable>? orderBy,
    _is.OrderByListBuilder<CampusIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusIssue>(
      where: where(CampusIssue.t),
      orderBy: orderBy?.call(CampusIssue.t),
      orderByList: orderByList?.call(CampusIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusIssueTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusIssue>(
      where: where?.call(CampusIssue.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusIssue] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusIssueTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusIssue>(
      where: where(CampusIssue.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
