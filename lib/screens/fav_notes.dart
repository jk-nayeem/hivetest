import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hivetest/controllers/Note_controller.dart';
import 'package:hivetest/models/notemodel.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavNotes extends StatelessWidget {
  FavNotes({super.key});

  // NoteController _con = Get.put(NoteController());

  final Box favdb = Hive.box('favnotes');

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NoteController>(
      builder: (_) {
        return favdb.keys.length == 0
            ? Center(child: Text('No Fav Notes Found'))
            : ValueListenableBuilder(
                valueListenable: favdb.listenable(),
                builder: (context, favdb, child) {
                  return ListView.builder(
                    itemCount: favdb.keys.length,
                    itemBuilder: (context, index) {
                      Notemodel note = favdb.getAt(index);
                      return ListTile(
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
                            // _con.addToFav(index, !note.isFav);
                          },
                          icon: Icon(Icons.favorite),
                        ),
                      );
                    },
                  );
                },
              );
      },
    );
  }
}
