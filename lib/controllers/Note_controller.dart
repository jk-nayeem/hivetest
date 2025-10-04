import 'package:get/get.dart';
import 'package:hivetest/models/notemodel.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class NoteController extends GetxController {
  // List<Notemodel> notes = [];
  // List<Notemodel> favNotes = [];

  final Box db = Hive.box('notes');
  final Box Favdb = Hive.box('favnotes');

  void addNote(Notemodel note) {
    db.add(note);
    update();
  }

  void addfavNote(int index, bool isFav) {
    // notes[index].isFav = isFav;
    Notemodel tempNote = db.getAt(index);
    tempNote.isFav = isFav;
    db.putAt(index, tempNote);
    update();
    if (tempNote.isFav == true) {
      Favdb.add(tempNote);
      update();
    } else {
      // int favIndex = favNotes.indexOf(notes[index]);
      int favIndex = Favdb.values.toList().indexOf(tempNote);
      Favdb.deleteAt(favIndex);
      update();
    }
  }

  void deleteNote(int index) {
    int inFavIndex = Favdb.values.toList().indexOf(db.getAt(index));
    if (inFavIndex == -1) {
      // notes.removeAt(index);
      db.deleteAt(index);
      update();
    } else {
      db.deleteAt(index);
      Favdb.deleteAt(inFavIndex);
      update();
    }
  }

  void updateNote(int index, Notemodel note) {
    Notemodel tempNote = db.getAt(index);
    bool tempFav = tempNote.isFav;
    note.isFav = tempFav;
    int inFavIndex = Favdb.values.toList().indexOf(tempNote);
    if (inFavIndex == -1) {
      // notes.removeAt(index);
      // notes.insert(index, note);
      // notes[index].isFav = tempFav;

      db.putAt(index, note);
      update();
    } else {
      // notes.removeAt(index);
      // notes.insert(index, note);
      // notes[index].isFav = tempFav;

      db.putAt(index, note);

      // favNotes.removeAt(inFavIndex);
      // favNotes.insert(inFavIndex, note);

      Favdb.putAt(inFavIndex, note);
      update();
    }
  }
}
