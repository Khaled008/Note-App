import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/theme_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/widgets/note_card.dart';
import 'package:notes_app/screens/note_edit_screen.dart';
import 'package:notes_app/screens/note_view_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<NoteModel> _notes = [];
  final List<String> menuOptions = ['Sort', 'Select Notes', 'List Mode'];
  final TextEditingController _searchController = TextEditingController();
  bool _isListMode = false;

  void _createNewNote() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NoteEditScreen(
          onSave: (note) {
            setState(() {
              _notes.add(note);
            });
          },
        ),
      ),
    );
  }

  void _openBottomMenu() {
    menuOptions[2] = _isListMode ? 'Grid Mode' : 'List Mode';

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: menuOptions.length,
            separatorBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: const Divider(
                  height: 1,
                  color: Colors.black,
                ),
              );
            },
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  menuOptions[index],
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  if (index == 0) {
                    _notes.sort((a, b) => a.title.compareTo(b.title));
                    setState(() {});
                  } else if (index == 2) {
                    setState(() {
                      _isListMode = !_isListMode;
                    });
                  }
                },
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredNotes = _notes.where((note) {
      final query = _searchController.text.toLowerCase();
      return note.title.toLowerCase().contains(query) ||
          note.content.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          "Notely",
          style:
              GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          Row(
            children: [
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, _) {
                  return Switch(
                    value: themeProvider.themeMode == ThemeMode.dark,
                    onChanged: (value) => themeProvider.toggleTheme(value),
                  );
                },
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(right: 12.0, top: 8.0),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Center(
              child: IconButton(
                icon: const Icon(Icons.more_horiz, size: 20),
                onPressed: _openBottomMenu,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(
                  fontFamily: GoogleFonts.montserrat().fontFamily,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                filled: true,
                fillColor: Color(0xFFD9D9D9),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: _isListMode
                ? ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredNotes.length,
                    itemBuilder: (context, index) {
                      final note = filteredNotes[index];
                      return NoteCard(
                        note: note,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => NoteViewScreen(
                                note: note,
                                onDelete: () {
                                  setState(() {
                                    _notes.remove(note);
                                  });
                                  Navigator.of(context).pop();
                                },
                                onShare: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text("Share not implemented.")),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredNotes.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 3 / 2,
                    ),
                    itemBuilder: (context, index) {
                      final note = filteredNotes[index];
                      return NoteCard(
                        note: note,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => NoteViewScreen(
                                note: note,
                                onDelete: () {
                                  setState(() {
                                    _notes.remove(note);
                                  });
                                  Navigator.of(context).pop();
                                },
                                onShare: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text("Share not implemented.")),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        elevation: 8,
        onPressed: _createNewNote,
        backgroundColor: Color(0xFF2F1A1A),
        foregroundColor: Colors.white,
        child: const Icon(
          Icons.add,
          size: 58,
        ),
      ),
    );
  }
}
