import 'package:flutter/material.dart';

class NoteOptionsMenu extends StatelessWidget {
  final VoidCallback onDelete;
  final VoidCallback onShare;
  final VoidCallback onAttach;
  final VoidCallback onLock;
  final VoidCallback onPin;

  const NoteOptionsMenu({
    super.key,
    required this.onDelete,
    required this.onShare,
    required this.onAttach,
    required this.onLock,
    required this.onPin,
  });

  void _showBottomSheet(BuildContext context) {
    final List<_OptionItem> options = [
      _OptionItem("Add Attachment", onAttach),
      _OptionItem("Delete Note", onDelete),
      _OptionItem("Share Note", onShare),
      _OptionItem("Lock Note", onLock),
      _OptionItem("Pin to top", onPin),
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (_) {
        return SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF9F8FF),
              border: Border.all(color: Colors.black, width: 1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x66000000), // #00000040
                  offset: Offset(0, -4),
                  blurRadius: 23,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: options.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, color: Colors.black),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return ListTile(
                    title: Text(
                      option.label,
                      style: const TextStyle(
                        color: Color(0xFF251A1A),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      option.onTap();
                    },
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12.0, top: 8.0),
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: IconButton(
        icon: const Icon(Icons.more_horiz, size: 20),
        onPressed: () => _showBottomSheet(context),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }
}

class _OptionItem {
  final String label;
  final VoidCallback onTap;
  _OptionItem(this.label, this.onTap);
}
