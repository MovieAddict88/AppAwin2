import 'package:flutter/material.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _searchController = TextEditingController();
  String _filterRole = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: _buildUserList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  labelText: 'Search users',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 16),
            DropdownButtonFormField<String>(
              value: _filterRole,
              decoration: const InputDecoration(
                labelText: 'Role',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All')),
                DropdownMenuItem(value: 'parent', child: Text('Parents')),
                DropdownMenuItem(value: 'kid', child: Text('Kids')),
              ],
              onChanged: (value) => setState(() => _filterRole = value!),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 10,
      itemBuilder: (context, index) {
        final isParent = index % 3 == 0;
        return _UserListItem(
          name: isParent ? 'Parent ${index + 1}' : 'Kid ${index + 1}',
          email: isParent ? 'parent$index@example.com' : 'kid$index@example.com',
          role: isParent ? 'Parent' : 'Kid',
          age: isParent ? null : 5 + (index % 5),
          lastActive: '${index + 1} hours ago',
          onView: () => _showUserDetails(context, index),
          onReset: () => _showResetConfirm(context, index),
          onDelete: () => _showDeleteConfirm(context, index),
        );
      },
    );
  }

  void _showUserDetails(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('User Details'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ListTile(
                leading: Icon(Icons.person),
                title: Text('Parent 1'),
                subtitle: Text('parent1@example.com'),
              ),
              const Divider(),
              const Text('Kid Profiles:', style: TextStyle(fontWeight: FontWeight.bold)),
              ...List.generate(3, (i) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.child_care)),
                title: Text('Kid ${i + 1}'),
                subtitle: Text('Age: ${5 + i}'),
              )),
              const Divider(),
              const Text('Progress Summary:', style: TextStyle(fontWeight: FontWeight.bold)),
              const ListTile(
                leading: Icon(Icons.star, color: Colors.amber),
                title: Text('Total Stars: 45'),
              ),
              const ListTile(
                leading: Icon(Icons.play_arrow, color: Colors.blue),
                title: Text('Games Played: 23'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showResetConfirm(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Progress'),
        content: const Text('Are you sure you want to reset this user\'s progress?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Progress reset successfully')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete User'),
        content: const Text('Are you sure you want to delete this user? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User deleted successfully')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _UserListItem extends StatelessWidget {
  final String name;
  final String email;
  final String role;
  final int? age;
  final String lastActive;
  final VoidCallback onView;
  final VoidCallback onReset;
  final VoidCallback onDelete;

  const _UserListItem({
    required this.name,
    required this.email,
    required this.role,
    this.age,
    required this.lastActive,
    required this.onView,
    required this.onReset,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(role == 'Parent' ? Icons.person : Icons.child_care),
        ),
        title: Text(name),
        subtitle: Text('$email • $role${age != null ? ' • Age $age' : ''}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              lastActive,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            IconButton(
              icon: const Icon(Icons.visibility),
              onPressed: onView,
              tooltip: 'View Details',
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: onReset,
              tooltip: 'Reset Progress',
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
              tooltip: 'Delete',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
