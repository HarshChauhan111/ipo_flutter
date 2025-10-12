import 'package:flutter/material.dart';

class AddPANDialog extends StatefulWidget {
  const AddPANDialog({super.key});

  @override
  State<AddPANDialog> createState() => _AddPANDialogState();
}

class _AddPANDialogState extends State<AddPANDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New PAN'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'PAN Number'),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a PAN number';
            }
            if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(value)) {
              return 'Invalid PAN format';
            }
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, _controller.text);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}