import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notes/Model/note.dart';

class NotesServices {
  // Tambahkan 'final' untuk memperbaiki error baris 5
  static final CollectionReference _notesCollection =
      FirebaseFirestore.instance.collection('notes');

  static Future<void> updateNotes(Note note) async {
    await _notesCollection.doc(note.id).set({
      'title': note.title,
      'content': note.content,
      'time': DateTime.now(),
    });
  }

  static Future<List<Note>> getNotes() async {
    QuerySnapshot snapshot = await _notesCollection
        .orderBy('time', descending: true)
        .get();

    var documents = snapshot.docs;
    List<Note> notes = [];

    for (var document in documents) {
      // 1. Simpan data ke variabel dan cast ke Map agar bisa dibaca Dart
      final data = document.data() as Map<String, dynamic>?;

      // 2. Lakukan pengecekan apakah data ada (tidak null)
      if (data != null) {
        notes.add(
          Note(
            id: document.id,
            title: data['title'] ?? '', 
            content: data['content'] ?? '',
            time: data['time']?.toString() ?? '',
          ),
        );
      }
    }
    return notes;
  }

  static Future<void> deleteNote(String id) async {
    await _notesCollection.doc(id).delete();
  }
}
