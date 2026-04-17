import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<String> notes = [];

  void addNote(String note) {
    setState(() {
      notes.add(note);
    });
  }

  void showDialogBox() {
    String input = "";
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Note"),
        content: TextField(
          onChanged: (value) => input = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              addNote(input);
              Navigator.pop(context);
            },
            child: Text("Add"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes")),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: notes.length,
        itemBuilder: (_, index) {
          return Card(
            margin: EdgeInsets.all(8),
            child: Center(child: Text(notes[index])),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showDialogBox,
        child: Icon(Icons.add),
      ),
    );
  }
}