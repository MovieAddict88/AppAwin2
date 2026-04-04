import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {},
            tooltip: 'Export Report',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRetentionCohort(),
            const SizedBox(height: 24),
            _buildDropOffAnalysis(),
            const SizedBox(height: 24),
            _buildAgeGroupAnalytics(),
            const SizedBox(height: 24),
            _buildMostFailedQuestions(),
          ],
        ),
      ),
    );
  }

  Widget _buildRetentionCohort() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'User Retention by Cohort',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value % 20 == 0) {
                            return Text('${value.toInt()}%', style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final weeks = ['W1', 'W2', 'W3', 'W4', 'W5', 'W6'];
                          if (value.toInt() >= 0 && value.toInt() < weeks.length) {
                            return Text(weeks[value.toInt()], style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 100),
                        FlSpot(1, 75),
                        FlSpot(2, 60),
                        FlSpot(3, 50),
                        FlSpot(4, 45),
                        FlSpot(5, 40),
                      ],
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 100),
                        FlSpot(1, 65),
                        FlSpot(2, 45),
                        FlSpot(3, 35),
                        FlSpot(4, 30),
                        FlSpot(5, 25),
                      ],
                      isCurved: true,
                      color: Colors.green,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendItem(color: Colors.blue, label: 'New Users'),
                const SizedBox(width: 16),
                _LegendItem(color: Colors.green, label: 'Returning Users'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropOffAnalysis() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Level Drop-off Analysis',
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
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value % 25 == 0) {
                            return Text('${value.toInt()}%', style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 1 && value.toInt() <= 10) {
                            return Text('L${value.toInt()}', style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 100, color: Colors.green.shade300)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 85, color: Colors.green.shade400)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 70, color: Colors.green.shade500)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 60, color: Colors.yellow.shade400)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 50, color: Colors.yellow.shade500)]),
                    BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 45, color: Colors.orange.shade400)]),
                    BarChartGroupData(x: 7, barRods: [BarChartRodData(toY: 40, color: Colors.orange.shade500)]),
                    BarChartGroupData(x: 8, barRods: [BarChartRodData(toY: 35, color: Colors.red.shade400)]),
                    BarChartGroupData(x: 9, barRods: [BarChartRodData(toY: 30, color: Colors.red.shade500)]),
                    BarChartGroupData(x: 10, barRods: [BarChartRodData(toY: 25, color: Colors.red.shade600)]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAgeGroupAnalytics() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Average Stars by Age Group',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 3,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text('${value.toInt()}⭐', style: const TextStyle(fontSize: 10));
                        },
                      ),
                    ),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final ages = ['3-4', '5-6', '7-8', '9-10', '11+'];
                          if (value.toInt() >= 0 && value.toInt() < ages.length) {
                            return Text(ages[value.toInt()], style: const TextStyle(fontSize: 10));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 2.1, color: Colors.purple)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 2.4, color: Colors.blue)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 2.6, color: Colors.teal)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 2.3, color: Colors.orange)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 2.0, color: Colors.red)]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMostFailedQuestions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Most Failed Quiz Questions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _FailedQuestionItem(
              rank: 1,
              question: 'What is the capital of France?',
              failureRate: '65%',
              category: 'Geography',
            ),
            const Divider(),
            _FailedQuestionItem(
              rank: 2,
              question: 'How many legs does a spider have?',
              failureRate: '58%',
              category: 'Animals',
            ),
            const Divider(),
            _FailedQuestionItem(
              rank: 3,
              question: 'What color do you get mixing blue and yellow?',
              failureRate: '52%',
              category: 'Colors',
            ),
            const Divider(),
            _FailedQuestionItem(
              rank: 4,
              question: 'Which planet is known as the Red Planet?',
              failureRate: '48%',
              category: 'Space',
            ),
            const Divider(),
            _FailedQuestionItem(
              rank: 5,
              question: 'How many days are in a week?',
              failureRate: '45%',
              category: 'Time',
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _FailedQuestionItem extends StatelessWidget {
  final int rank;
  final String question;
  final String failureRate;
  final String category;

  const _FailedQuestionItem({
    required this.rank,
    required this.question,
    required this.failureRate,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text('$rank'),
        backgroundColor: _getFailureColor(failureRate),
      ),
      title: Text(question, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(category),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: _getFailureColor(failureRate).withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          failureRate,
          style: TextStyle(
            color: _getFailureColor(failureRate),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Color _getFailureColor(String rate) {
    final value = double.tryParse(rate.replaceAll('%', '')) ?? 0;
    if (value >= 60) return Colors.red;
    if (value >= 50) return Colors.orange;
    return Colors.yellow;
  }
}
