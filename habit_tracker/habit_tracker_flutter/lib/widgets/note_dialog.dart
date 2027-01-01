// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Prompts the user to enter or edit a daily completion note.
Future<String?> showDailyNoteDialog(
  BuildContext context, {
  required String habitName,
  required String date,
  String? initialNote,
}) async {
  final controller = TextEditingController(text: initialNote ?? '');
  final result = await showDialog<String?>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Text(
        'Note for $habitName',
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            maxLines: 3,
            maxLength: 240,
            decoration: const InputDecoration(
              hintText: 'How did it go today?',
              labelText: 'Daily reflection / note',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(null),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(ctx).pop(controller.text),
          child: const Text('Save Note'),
        ),
      ],
    ),
  );
  return result;
}
