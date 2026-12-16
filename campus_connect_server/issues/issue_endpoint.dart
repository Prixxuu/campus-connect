
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class IssueEndpoint extends Endpoint {
  // Create a new campus issue.
  Future<CampusIssue> createIssue(
    Session session,
    String title,
    String description,
    String category,
  ) async {
    if (title.trim().isEmpty || description.trim().isEmpty) {
      throw ArgumentError('Title and description are required.');
    }

    final issue = CampusIssue(
      title: title.trim(),
      description: description.trim(),
      category: category,
      status: 'Pending',
      createdAt: DateTime.now(),
    );

    return await CampusIssue.db.insertRow(session, issue);
  }

  // Fetch all campus issues.
  Future<List<CampusIssue>> getIssues(Session session) async {
    return await CampusIssue.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  // Update an issue's status.
  Future<CampusIssue> updateStatus(
    Session session,
    int issueId,
    String newStatus,
  ) async {
    const allowed = ['Pending', 'In Progress', 'Resolved'];

    if (!allowed.contains(newStatus)) {
      throw ArgumentError('Invalid issue status.');
    }

    final issue = await CampusIssue.db.findById(session, issueId);

    if (issue == null) {
      throw Exception('Issue not found.');
    }

    issue.status = newStatus;

    return await CampusIssue.db.updateRow(session, issue);
  }
}
