import 'package:flutter/material.dart';
import 'package:notes_app/widgets/note_options_menu.dart';
import 'package:notes_app/models/note_model.dart';

class NoteViewScreen extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onDelete;
  final VoidCallback onShare;

  const NoteViewScreen({
    super.key,
    required this.note,
    required this.onDelete,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(note.title),
        actions: [
          NoteOptionsMenu(
            onDelete: onDelete,
            onShare: onShare,
            onAttach: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Attachment not implemented.")),
              );
            },
            onLock: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Lock not implemented.")),
              );
            },
            onPin: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Pin not implemented.")),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Text(
            note.content,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
