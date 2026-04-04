import 'package:flutter/material.dart';

class QuizManagerScreen extends StatefulWidget {
  const QuizManagerScreen({super.key});

  @override
  State<QuizManagerScreen> createState() => _QuizManagerScreenState();
}

class _QuizManagerScreenState extends State<QuizManagerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_upload),
            onPressed: () => _showImportDialog(),
            tooltip: 'Import CSV',
          ),
          IconButton(
            icon: const Icon(Icons.file_download),
            onPressed: () {},
            tooltip: 'Export CSV',
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddQuizDialog(),
            tooltip: 'Add Quiz',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: _buildQuizList(),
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
              child: DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'all', child: Text('All Categories')),
                  DropdownMenuItem(value: 'animals', child: Text('Animals')),
                  DropdownMenuItem(value: 'colors', child: Text('Colors')),
                  DropdownMenuItem(value: 'numbers', child: Text('Numbers')),
                ],
                onChanged: (value) {},
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DropdownButtonFormField<int>(
                decoration: const InputDecoration(
                  labelText: 'Level',
                  border: OutlineInputBorder(),
                ),
                items: List.generate(20, (index) => DropdownMenuItem(
                  value: index + 1,
                  child: Text('Level ${index + 1}'),
                )),
                onChanged: (value) {},
              ),
            ),
            const SizedBox(width: 16),
            DropdownButtonFormField<bool>(
              decoration: const InputDecoration(
                labelText: 'Status',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('All')),
                DropdownMenuItem(value: true, child: Text('Active')),
                DropdownMenuItem(value: false, child: Text('Inactive')),
              ],
              onChanged: (value) {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 10,
      itemBuilder: (context, index) {
        return _QuizListItem(
          id: 'q${index + 1}',
          question: 'What animal says "moo"?',
          category: 'Animals',
          level: (index % 5) + 1,
          isActive: index % 3 != 0,
          onEdit: () => _showEditQuizDialog(index),
          onDelete: () => _showDeleteConfirm(index),
        );
      },
    );
  }

  void _showAddQuizDialog() {
    showDialog(
      context: context,
      builder: (context) => _QuizFormDialog(
        onSave: (data) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Quiz added successfully')),
          );
        },
      ),
    );
  }

  void _showEditQuizDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => _QuizFormDialog(
        initialData: {
          'question': 'What animal says "moo"?',
          'options': ['Cat', 'Dog', 'Cow', 'Duck'],
          'correct': 2,
          'category': 'Animals',
          'level': 1,
        },
        onSave: (data) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Quiz updated successfully')),
          );
        },
      ),
    );
  }

  void _showDeleteConfirm(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Quiz'),
        content: const Text('Are you sure you want to delete this quiz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Quiz deleted successfully')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showImportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import Quiz CSV'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Upload a CSV file with quiz questions.'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file),
              label: const Text('Select File'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

class _QuizListItem extends StatelessWidget {
  final String id;
  final String question;
  final String category;
  final int level;
  final bool isActive;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _QuizListItem({
    required this.id,
    required this.question,
    required this.category,
    required this.level,
    required this.isActive,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Text('$level'),
        ),
        title: Text(question, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text('$category • Level $level'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Chip(
              label: Text(isActive ? 'Active' : 'Inactive'),
              backgroundColor: isActive ? Colors.green.shade100 : Colors.grey.shade200,
            ),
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

class _QuizFormDialog extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final Function(Map<String, dynamic>) onSave;

  const _QuizFormDialog({
    this.initialData,
    required this.onSave,
  });

  @override
  State<_QuizFormDialog> createState() => _QuizFormDialogState();
}

class _QuizFormDialogState extends State<_QuizFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _questionController;
  final List<TextEditingController> _optionControllers = List.generate(4, (_) => TextEditingController());
  int _correctAnswer = 0;
  String _category = 'animals';
  int _level = 1;

  @override
  void initState() {
    super.initState();
    _questionController = TextEditingController(text: widget.initialData?['question'] ?? '');
    if (widget.initialData != null) {
      final options = widget.initialData!['options'] as List;
      for (var i = 0; i < options.length && i < 4; i++) {
        _optionControllers[i].text = options[i];
      }
      _correctAnswer = widget.initialData!['correct'] ?? 0;
      _category = widget.initialData!['category'] ?? 'animals';
      _level = widget.initialData!['level'] ?? 1;
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    for (var controller in _optionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSave({
        'question': _questionController.text,
        'options': _optionControllers.map((c) => c.text).toList(),
        'correct': _correctAnswer,
        'category': _category,
        'level': _level,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialData == null ? 'Add Quiz' : 'Edit Quiz'),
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
                  controller: _questionController,
                  decoration: const InputDecoration(
                    labelText: 'Question',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                ...List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Radio<int>(
                          value: index,
                          groupValue: _correctAnswer,
                          onChanged: (value) => setState(() => _correctAnswer = value!),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _optionControllers[index],
                            decoration: InputDecoration(
                              labelText: 'Option ${index + 1}',
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _category,
                        decoration: const InputDecoration(
                          labelText: 'Category',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'animals', child: Text('Animals')),
                          DropdownMenuItem(value: 'colors', child: Text('Colors')),
                          DropdownMenuItem(value: 'numbers', child: Text('Numbers')),
                          DropdownMenuItem(value: 'shapes', child: Text('Shapes')),
                        ],
                        onChanged: (value) => setState(() => _category = value!),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        value: _level,
                        decoration: const InputDecoration(
                          labelText: 'Level',
                          border: OutlineInputBorder(),
                        ),
                        items: List.generate(20, (index) => DropdownMenuItem(
                          value: index + 1,
                          child: Text('Level ${index + 1}'),
                        )),
                        onChanged: (value) => setState(() => _level = value!),
                      ),
                    ),
                  ],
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
