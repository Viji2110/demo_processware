import 'package:flutter/material.dart';
import 'dart:math';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final Random _random;
  late int _totalUsers;
  late int _activeUsers;
  late int _totalQueries;
  late int _resolvedQueries;
  late int _positiveFeedback;
  late int _negativeFeedback;

  @override
  void initState() {
    super.initState();
    _random = Random();
    _generateRandomData();
  }

  void _generateRandomData() {
    setState(() {
      _totalUsers = _random.nextInt(10000) + 5000;
      _activeUsers = _random.nextInt((_totalUsers / 2).round()) + 1000;
      _totalQueries = _random.nextInt(50000) + 10000;
      _resolvedQueries = _random.nextInt((_totalQueries / 2).round()) + 5000;
      _positiveFeedback = _random.nextInt(1000) + 500;
      _negativeFeedback = _random.nextInt(200) + 50;
    });
  }

  Widget _buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    String? subtitle,
  }) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withValues(alpha: 0.1),
              color.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 24,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: _generateRandomData,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh Data',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackCard() {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.orange.withValues(alpha: 0.1),
              Colors.orange.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.feedback,
                    color: Colors.orange,
                    size: 24,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: _generateRandomData,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh Data',
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Feedback',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.thumb_up,
                        color: Colors.green,
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _positiveFeedback.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const Text(
                        'Positive',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.thumb_down,
                        color: Colors.red,
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _negativeFeedback.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const Text(
                        'Negative',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/query-analytics');
            },
            icon: const Icon(Icons.analytics),
            tooltip: 'Query Analytics',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Responsive grid layout
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 1200) {
                  // Desktop layout - 4 columns
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                    children: [
                      _buildCard(
                        title: 'Total Users',
                        value: _totalUsers.toString(),
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                      _buildCard(
                        title: 'Active Users',
                        value: _activeUsers.toString(),
                        icon: Icons.person,
                        color: Colors.green,
                      ),
                      _buildCard(
                        title: 'Total Queries',
                        value: _totalQueries.toString(),
                        icon: Icons.question_answer,
                        color: Colors.purple,
                      ),
                      _buildCard(
                        title: 'Resolved Queries',
                        value: _resolvedQueries.toString(),
                        icon: Icons.check_circle,
                        color: Colors.orange,
                      ),
                    ],
                  );
                } else if (constraints.maxWidth > 800) {
                  // Tablet layout - 2 columns
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                    children: [
                      _buildCard(
                        title: 'Total Users',
                        value: _totalUsers.toString(),
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                      _buildCard(
                        title: 'Active Users',
                        value: _activeUsers.toString(),
                        icon: Icons.person,
                        color: Colors.green,
                      ),
                      _buildCard(
                        title: 'Total Queries',
                        value: _totalQueries.toString(),
                        icon: Icons.question_answer,
                        color: Colors.purple,
                      ),
                      _buildCard(
                        title: 'Resolved Queries',
                        value: _resolvedQueries.toString(),
                        icon: Icons.check_circle,
                        color: Colors.orange,
                      ),
                    ],
                  );
                } else {
                  // Mobile layout - 1 column
                  return Column(
                    children: [
                      _buildCard(
                        title: 'Total Users',
                        value: _totalUsers.toString(),
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 16),
                      _buildCard(
                        title: 'Active Users',
                        value: _activeUsers.toString(),
                        icon: Icons.person,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 16),
                      _buildCard(
                        title: 'Total Queries',
                        value: _totalQueries.toString(),
                        icon: Icons.question_answer,
                        color: Colors.purple,
                      ),
                      const SizedBox(height: 16),
                      _buildCard(
                        title: 'Resolved Queries',
                        value: _resolvedQueries.toString(),
                        icon: Icons.check_circle,
                        color: Colors.orange,
                      ),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 24),
            const Text(
              'Feedback',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Feedback section
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  // Desktop/Tablet - 2 columns
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                    children: [
                      _buildFeedbackCard(),
                      _buildCard(
                        title: 'Satisfaction Rate',
                        value:
                            '${((_positiveFeedback / (_positiveFeedback + _negativeFeedback)) * 100).toStringAsFixed(1)}%',
                        icon: Icons.sentiment_satisfied,
                        color: Colors.teal,
                        subtitle: 'Based on user feedback',
                      ),
                    ],
                  );
                } else {
                  // Mobile - 1 column
                  return Column(
                    children: [
                      _buildFeedbackCard(),
                      const SizedBox(height: 16),
                      _buildCard(
                        title: 'Satisfaction Rate',
                        value:
                            '${((_positiveFeedback / (_positiveFeedback + _negativeFeedback)) * 100).toStringAsFixed(1)}%',
                        icon: Icons.sentiment_satisfied,
                        color: Colors.teal,
                        subtitle: 'Based on user feedback',
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
