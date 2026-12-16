import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class IssueEndpoint extends Endpoint {
  Future<CampusIssue> createIssue(
    Session session,
    String title,
    String description,
    String category,
  ) async {
    final issue = CampusIssue(
      title: title,
      description: description,
      category: category,
      status: 'Pending',
      createdAt: DateTime.now(),
    );

    return await CampusIssue.db.insertRow(session, issue);
  }

  Future<List<CampusIssue>> getIssues(Session session) async {
    return await CampusIssue.db.find(session);
  }

  Future<CampusIssue> updateStatus(
    Session session,
    int issueId,
    String newStatus,
  ) async {
    final issue = await CampusIssue.db.findById(session, issueId);

    if (issue == null) {
      throw Exception('Issue not found');
    }

    issue.status = newStatus;
    return await CampusIssue.db.updateRow(session, issue);
  }
}