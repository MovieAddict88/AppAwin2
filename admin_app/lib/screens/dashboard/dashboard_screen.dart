import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.go('/auth'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMetricsCards(),
            const SizedBox(height: 24),
            _buildQuickActions(),
            const SizedBox(height: 24),
            _buildRecentActivity(),
            const SizedBox(height: 24),
            _buildUsageChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsCards() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _MetricCard(
          icon: Icons.people,
          title: 'Total Users',
          value: '1,234',
          color: Colors.blue,
          change: '+12%',
        ),
        _MetricCard(
          icon: Icons.person_add,
          title: 'New Users',
          value: '45',
          color: Colors.green,
          change: '+8%',
        ),
        _MetricCard(
          icon: Icons.games,
          title: 'Games Played',
          value: '5,678',
          color: Colors.purple,
          change: '+23%',
        ),
        _MetricCard(
          icon: Icons.star,
          title: 'Avg Stars',
          value: '2.4',
          color: Colors.amber,
          change: '+5%',
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ActionButton(
                  icon: Icons.quiz,
                  label: 'Manage Quizzes',
                  color: Colors.purple,
                  onTap: () => context.go('/content/quiz'),
                ),
                _ActionButton(
                  icon: Icons.menu_book,
                  label: 'Manage Stories',
                  color: Colors.amber,
                  onTap: () => context.go('/content/stories'),
                ),
                _ActionButton(
                  icon: Icons.people,
                  label: 'Manage Users',
                  color: Colors.blue,
                  onTap: () => context.go('/users'),
                ),
                _ActionButton(
                  icon: Icons.analytics,
                  label: 'View Analytics',
                  color: Colors.green,
                  onTap: () => context.go('/analytics'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Activity',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _ActivityItem(
              icon: Icons.person_add,
              title: 'New user registered',
              subtitle: 'user@example.com',
              time: '2 minutes ago',
            ),
            const Divider(),
            _ActivityItem(
              icon: Icons.quiz,
              title: 'Quiz level 5 completed',
              subtitle: 'By kid_123',
              time: '5 minutes ago',
            ),
            const Divider(),
            _ActivityItem(
              icon: Icons.edit,
              title: 'Story "The Lost Kitten" updated',
              subtitle: 'By admin',
              time: '1 hour ago',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsageChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Peak Usage Hours',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final hours = ['6AM', '9AM', '12PM', '3PM', '6PM', '9PM'];
                          if (value.toInt() >= 0 && value.toInt() < hours.length) {
                            return Text(hours[value.toInt()], style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 20, color: Colors.blue.shade300)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 35, color: Colors.blue.shade400)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 60, color: Colors.blue.shade500)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 95, color: Colors.blue.shade600)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 80, color: Colors.blue.shade500)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 40, color: Colors.blue.shade400)]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;
  final String change;

  const _MetricCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
    required this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              change,
              style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(time, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
    );
  }
}
