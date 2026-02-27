import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/notes_model.dart';
import 'about_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({Key? key}) : super(key: key);

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final TextEditingController _controller = TextEditingController();
  bool _isImportant = false;

  late Box<NotesModel> notesBox;

  @override
  void initState() {
    super.initState();
    notesBox = Hive.box<NotesModel>('NotesBox');
  }

  void _addNote() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      final note = NotesModel(
        title: text,
        isImportant: _isImportant,
      );
      notesBox.add(note);
      _controller.clear();
      setState(() {
        _isImportant = false;
      });
    }
  }

  void _deleteNote(NotesModel note) {
    note.delete();
  }

  void _editNoteDialog(NotesModel note) {
    _controller.text = note.title;
    bool isEditingImportant = note.isImportant;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Catatan'),
        content: StatefulBuilder(
          builder: (context, setStateDialog) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(hintText: 'Edit catatan...'),
                ),
                const SizedBox(height: 10),
                CheckboxListTile(
                  value: isEditingImportant,
                  onChanged: (value) {
                    setStateDialog(() {
                      isEditingImportant = value ?? false;
                    });
                  },
                  title: const Text("Tandai sebagai penting"),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final newText = _controller.text.trim();
              if (newText.isNotEmpty) {
                note.title = newText;
                note.isImportant = isEditingImportant;
                note.save();
                _controller.clear();
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Row(
          children: const [
            Icon(Icons.note_alt, color: Colors.white),
            SizedBox(width: 8),
            Text('My Notes', style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: Colors.lightBlue,
              child: Icon(Icons.edit_note, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Tulis catatan...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    value: _isImportant,
                    onChanged: (value) {
                      setState(() {
                        _isImportant = value ?? false;
                      });
                    },
                    title: const Text("Tandai sebagai penting"),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _addNote,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Tambah',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: notesBox.listenable(),
                builder: (context, Box<NotesModel> box, _) {
                  if (box.isEmpty) {
                    return const Center(
                      child: Text('Belum ada catatan...', style: TextStyle(color: Colors.grey)),
                    );
                  }

                  final notes = box.values.toList()
                    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

                  return ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      final note = notes[index];

                      return Card(
                        color: note.isImportant ? Colors.pink.shade50 : Colors.white,
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: Icon(
                            note.isImportant ? Icons.star : Icons.note,
                            color: note.isImportant ? Colors.pink : Colors.lightBlue,
                          ),
                          title: Text(note.title),
                          subtitle: Text(
                            'Dibuat: ${note.createdAt.toLocal().toString().substring(0, 16)}',
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.green),
                                onPressed: () => _editNoteDialog(note),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteNote(note),
                              ),
                            ],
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
      ),
    );
  }
}
