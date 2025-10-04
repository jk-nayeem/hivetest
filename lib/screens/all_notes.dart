import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hivetest/controllers/Note_controller.dart';
import 'package:hivetest/models/notemodel.dart';
import 'package:hivetest/screens/update_note.dart';
import 'package:hivetest/screens/view_note.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AllNotes extends StatelessWidget {
  AllNotes({super.key});

  NoteController _con = Get.put(NoteController());

  final Box db = Hive.box('notes');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<NoteController>(
        builder: (_) {
          return db.keys.length == 0
              ? Center(child: Text('No Notes Found'))
              : ValueListenableBuilder(
                  valueListenable: db.listenable(),
                  builder: (context, db, child) {
                    return ListView.builder(
                      itemCount: db.keys.length,
                      itemBuilder: (context, index) {
                        Notemodel note = db.getAt(index);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            tileColor: Colors.deepPurple[50],
                            title: Text(
                              '${note.title}',
                              style: TextStyle(fontSize: 20),
                            ),
                            subtitle: Text(
                              '${note.description}',

                              style: TextStyle(fontSize: 18),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                _con.addfavNote(index, !note.isFav);
                              },
                              icon: Icon(
                                (note.isFav)
                                    ? Icons.favorite
                                    : Icons.favorite_border_outlined,
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ViewNote(note: note, index: index),
                                ),
                              );
                            },
                            onLongPress: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      UpdateNote(note: note, index: index),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                );
        },
      ),
    );
  }
}
