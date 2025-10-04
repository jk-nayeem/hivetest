import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hivetest/controllers/Note_controller.dart';
import 'package:hivetest/models/notemodel.dart';

class ViewNote extends StatelessWidget {
  Notemodel note;
  int index;
  ViewNote({super.key, required this.note, required this.index});

  NoteController _controller = Get.put(NoteController());

  @override
  Widget build(BuildContext context) {
    void deleteNote() {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Want to delete note?"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _controller.deleteNote(index);
                  Navigator.pop(context);
                },
                child: Text('Yes'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('No'),
              ),
            ],
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(note.title, style: TextStyle(fontSize: 24)),
        backgroundColor: Colors.deepPurple[300],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: deleteNote,
            icon: Icon(Icons.delete, size: 30),
            padding: EdgeInsets.only(right: 15),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          // height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.date,
                  style: TextStyle(fontSize: 17, fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 15),
                Text(note.description, style: TextStyle(fontSize: 19)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
