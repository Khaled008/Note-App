class NoteModel {
  final String id;
  String title;
  String content;
  DateTime dateCreated;
  bool isPinned;
  bool isLocked;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.dateCreated,
    this.isPinned = false,
    this.isLocked = false,
  });
}
