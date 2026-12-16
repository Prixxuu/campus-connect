
import 'package:flutter/material.dart';
import 'package:campus_connect_client/campus_connect_client.dart';
import 'client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CampusConnectApp());
}

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusConnect',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3157D5),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<CampusIssue> issues = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadIssues();
  }

  Future<void> loadIssues() async {
    setState(() {
      loading = true;
      error = null;
    });

    try {
      final result = await client.issue.getIssues();
      if (!mounted) return;
      setState(() {
        issues = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  Future<void> createIssue() async {
    final data = await showDialog<List<String>>(
      context: context,
      builder: (_) => const NewIssueDialog(),
    );

    if (data == null) return;

    try {
      await client.issue.createIssue(
        data[0],
        data[1],
        data[2],
      );

      await loadIssues();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Issue submitted successfully!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Submission failed: $e')),
      );
    }
  }

  Future<void> updateIssue(CampusIssue issue, String status) async {
    if (issue.id == null) return;

    try {
      await client.issue.updateStatus(issue.id!, status);
      await loadIssues();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Update failed: $e')),
      );
    }
  }

  int count(String status) =>
      issues.where((issue) => issue.status == status).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF182B55),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.hub_rounded),
            SizedBox(width: 10),
            Text('CampusConnect',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: loadIssues,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh issues',
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createIssue,
        icon: const Icon(Icons.add),
        label: const Text('Report Issue'),
      ),
      body: RefreshIndicator(
        onRefresh: loadIssues,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Campus Issue Management',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF182B55),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Report, track and resolve campus problems.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),

            // Statistics
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Total',
                    value: issues.length,
                    color: Colors.indigo,
                    icon: Icons.assignment,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    title: 'Pending',
                    value: count('Pending'),
                    color: Colors.orange,
                    icon: Icons.pending_actions,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    title: 'Resolved',
                    value: count('Resolved'),
                    color: Colors.green,
                    icon: Icons.check_circle,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Reported Issues',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${issues.length} records'),
              ],
            ),
            const SizedBox(height: 14),

            if (loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(35),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (error != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.red, size: 35),
                      const SizedBox(height: 8),
                      const Text('Could not load issues'),
                      Text(error!,
                          style: const TextStyle(fontSize: 11)),
                      TextButton(
                        onPressed: loadIssues,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            else if (issues.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Column(
                    children: [
                      Icon(Icons.inbox_outlined,
                          size: 45, color: Colors.grey),
                      SizedBox(height: 10),
                      Text('No issues reported yet.'),
                      Text('Be the first to report a campus issue!'),
                    ],
                  ),
                ),
              )
            else
              ...issues.map(
                (issue) => IssueCard(
                  issue: issue,
                  onStatusChanged: (status) =>
                      updateIssue(issue, status),
                ),
              ),

            const SizedBox(height: 70),
          ],
        ),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final int value;
  final Color color;
  final IconData icon;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 17,
          horizontal: 10,
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class IssueCard extends StatelessWidget {
  final CampusIssue issue;
  final ValueChanged<String> onStatusChanged;

  const IssueCard({
    super.key,
    required this.issue,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (issue.status) {
      'Resolved' => Colors.green,
      'In Progress' => Colors.blue,
      _ => Colors.orange,
    };

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    issue.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(Icons.circle, color: statusColor, size: 10),
                const SizedBox(width: 5),
                Text(
                  issue.status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 9),
            Text(issue.description),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  label: Text(issue.category),
                  visualDensity: VisualDensity.compact,
                ),
                const Spacer(),
                DropdownButton<String>(
                  value: issue.status,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(
                      value: 'Pending',
                      child: Text('Pending'),
                    ),
                    DropdownMenuItem(
                      value: 'In Progress',
                      child: Text('In Progress'),
                    ),
                    DropdownMenuItem(
                      value: 'Resolved',
                      child: Text('Resolved'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null && value != issue.status) {
                      onStatusChanged(value);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NewIssueDialog extends StatefulWidget {
  const NewIssueDialog({super.key});

  @override
  State<NewIssueDialog> createState() => _NewIssueDialogState();
}

class _NewIssueDialogState extends State<NewIssueDialog> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String category = 'Infrastructure';

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Report Campus Issue'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Issue title',
                hintText: 'e.g. Broken classroom projector',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Infrastructure',
                  child: Text('Infrastructure'),
                ),
                DropdownMenuItem(
                  value: 'Wi-Fi',
                  child: Text('Wi-Fi'),
                ),
                DropdownMenuItem(
                  value: 'Maintenance',
                  child: Text('Maintenance'),
                ),
                DropdownMenuItem(
                  value: 'Other',
                  child: Text('Other'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => category = value);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (titleController.text.trim().isEmpty ||
                descriptionController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please complete all fields.'),
                ),
              );
              return;
            }

            Navigator.pop(context, [
              titleController.text,
              descriptionController.text,
              category,
            ]);
          },
          child: const Text('Submit Issue'),
        ),
      ],
    );
  }
}
