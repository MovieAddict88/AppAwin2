import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Sound Effects'),
              subtitle: const Text('Enable sound effects in games'),
              value: true,
              onChanged: (value) {},
            ),
          ),
          Card(
            child: SwitchListTile(
              title: const Text('Music'),
              subtitle: const Text('Enable background music'),
              value: true,
              onChanged: (value) {},
            ),
          ),
          Card(
            child: SwitchListTile(
              title: const Text('Haptic Feedback'),
              subtitle: const Text('Vibrate on interactions'),
              value: true,
              onChanged: (value) {},
            ),
          ),
          Card(
            child: SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Use dark theme'),
              value: false,
              onChanged: (value) {},
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.timer),
              title: const Text('Daily Play Limit'),
              subtitle: const Text('Set maximum play time per day'),
              trailing: const Text('1 hour'),
              onTap: () {},
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Play Hours'),
              subtitle: const Text('Schedule allowed play hours'),
              trailing: const Text('Anytime'),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Reset Progress'),
              subtitle: const Text('Clear all game progress'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.download),
              title: const Text('Export Data'),
              subtitle: const Text('Download all progress data'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete Account'),
            ),
          ),
        ],
      ),
    );
  }
}
