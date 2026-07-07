import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/note.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> notes = [];

  void loadNotes() async {
    notes = await DatabaseHelper.instance.getNotes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.blue[50],
        title: Text("Confirmation"),
        content: Text("Voulez-vous supprimer cette note ?"),
        actions: [
          TextButton(
            child: Text("Non"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: Text("Oui"),
            onPressed: () async {
              await DatabaseHelper.instance.deleteNote(id);
              Navigator.pop(context);
              loadNotes();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mes Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddNoteScreen()),
          );
          loadNotes();
        },
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];

          return Card(
            child: ListTile(
              title: Text(note.title),
              subtitle: Text(note.content),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)),
                );
                loadNotes();
              },
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bouton Modifier
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),

                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditNoteScreen(note: note),
                        ),
                      );

                      loadNotes();
                    },
                  ),

                  // Bouton Supprimer
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),

                    onPressed: () => confirmDelete(note.id!),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
