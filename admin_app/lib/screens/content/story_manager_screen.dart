import 'package:flutter/material.dart';

class StoryManagerScreen extends StatelessWidget {
  const StoryManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Story Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddStoryDialog(context),
            tooltip: 'Add Story',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return _StoryListItem(
            title: index == 0 ? 'The Lost Kitten' : 'Story ${index + 1}',
            difficulty: index % 3 == 0 ? 'Easy' : (index % 3 == 1 ? 'Medium' : 'Hard'),
            isFeatured: index < 3,
            reads: (index + 1) * 123,
            onEdit: () => _showEditStoryDialog(context, index),
            onDelete: () {},
          );
        },
      ),
    );
  }

  void _showAddStoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _StoryFormDialog(
        onSave: (data) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Story added successfully')),
          );
        },
      ),
    );
  }

  void _showEditStoryDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => _StoryFormDialog(
        initialData: {
          'title': 'The Lost Kitten',
          'content': 'Tommy the kitten was playing in the garden...',
          'difficulty': 'Easy',
          'featured': true,
        },
        onSave: (data) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Story updated successfully')),
          );
        },
      ),
    );
  }
}

class _StoryListItem extends StatelessWidget {
  final String title;
  final String difficulty;
  final bool isFeatured;
  final int reads;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _StoryListItem({
    required this.title,
    required this.difficulty,
    required this.isFeatured,
    required this.reads,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.menu_book),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            if (isFeatured)
              Chip(
                label: const Text('Featured', style: TextStyle(fontSize: 10)),
                backgroundColor: Colors.amber.shade100,
                padding: EdgeInsets.zero,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
          ],
        ),
        subtitle: Text('$difficulty • $reads reads'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryFormDialog extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final Function(Map<String, dynamic>) onSave;

  const _StoryFormDialog({
    this.initialData,
    required this.onSave,
  });

  @override
  State<_StoryFormDialog> createState() => _StoryFormDialogState();
}

class _StoryFormDialogState extends State<_StoryFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  String _difficulty = 'easy';
  bool _featured = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialData?['title'] ?? '');
    _contentController = TextEditingController(text: widget.initialData?['content'] ?? '');
    _difficulty = widget.initialData?['difficulty'] ?? 'easy';
    _featured = widget.initialData?['featured'] ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSave({
        'title': _titleController.text,
        'content': _contentController.text,
        'difficulty': _difficulty,
        'featured': _featured,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialData == null ? 'Add Story' : 'Edit Story'),
      content: SizedBox(
        width: double.maxFinite,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _contentController,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 10,
                  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _difficulty,
                  decoration: const InputDecoration(
                    labelText: 'Difficulty',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'easy', child: Text('Easy')),
                    DropdownMenuItem(value: 'medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'hard', child: Text('Hard')),
                  ],
                  onChanged: (value) => setState(() => _difficulty = value!),
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Featured'),
                  value: _featured,
                  onChanged: (value) => setState(() => _featured = value),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
