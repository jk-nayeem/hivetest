import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hivetest/controllers/Note_controller.dart';
import 'package:hivetest/models/notemodel.dart';
import 'package:hivetest/screens/all_notes.dart';
import 'package:hivetest/screens/fav_notes.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List _pages = [AllNotes(), FavNotes()];
  int currentIndex = 0;

  TextEditingController titleCon = TextEditingController();
  TextEditingController desCon = TextEditingController();

  NoteController _con = Get.put(NoteController());

  updateIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hive Test"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple[300],
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add Note"),
                content: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 300,
                  child: Column(
                    children: [
                      TextField(
                        controller: titleCon,
                        decoration: InputDecoration(
                          labelText: "Note Title",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextField(
                        controller: desCon,
                        maxLines: 4,
                        decoration: InputDecoration(
                          labelText: "Note Description",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      titleCon.clear();
                      desCon.clear();
                      Navigator.pop(context);
                    },
                    child: Text('cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _con.addNote(
                        Notemodel(
                          title: titleCon.text,
                          description: desCon.text,
                          date: 'later',
                        ),
                      );
                      titleCon.clear();
                      desCon.clear();
                      Navigator.pop(context);
                    },
                    child: Text('save'),
                  ),
                ],
                actionsAlignment: MainAxisAlignment.end,
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.all_inbox),
            label: 'all inbox',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'fav notes',
          ),
        ],
        onTap: updateIndex,
      ),
      body: _pages[currentIndex],
    );
  }
}
