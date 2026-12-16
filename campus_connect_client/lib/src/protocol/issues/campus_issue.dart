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

abstract class CampusIssue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String description;

  String category;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusIssue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
