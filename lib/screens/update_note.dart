import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hivetest/controllers/Note_controller.dart';
import 'package:hivetest/models/notemodel.dart';

class UpdateNote extends StatelessWidget {
  Notemodel note;
  int index;
  UpdateNote({super.key, required this.note, required this.index});

  NoteController _controller = Get.put(NoteController());

  TextEditingController _updateCon = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _updateCon.text = note.description;
    return Scaffold(
      appBar: AppBar(
        title: Text(note.title, style: TextStyle(fontSize: 24)),
        backgroundColor: Colors.deepPurple[300],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              TextField(
                controller: _updateCon,
                maxLines: 28,
                decoration: InputDecoration(border: InputBorder.none),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  _controller.updateNote(
                    index,
                    Notemodel(title: note.title, description: _updateCon.text),
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Updated'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple[400],
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: Text(
                  'Update',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
