import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../models/note.dart';

class NotesController extends GetxController {
  NotesController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  final RxBool isSaving = false.obs;

  CollectionReference<Map<String, dynamic>> get _notesCollection =>
      _firestore.collection('notes');

  Stream<List<Note>> get notesStream {
    return _notesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map(Note.fromFirestore).toList();
        });
  }

  Future<void> createNote({
    required String title,
    required String description,
  }) async {
    await _runFirestoreAction(() {
      final note = Note(id: '', title: title, description: description);
      return _notesCollection.add(note.toCreateMap());
    }, successMessage: 'Note created successfully');
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String description,
  }) async {
    await _runFirestoreAction(() {
      final note = Note(id: id, title: title, description: description);
      return _notesCollection.doc(id).update(note.toUpdateMap());
    }, successMessage: 'Note updated successfully');
  }

  Future<void> deleteNote(String id) async {
    await _runFirestoreAction(
      () => _notesCollection.doc(id).delete(),
      successMessage: 'Note deleted successfully',
    );
  }

  Future<void> _runFirestoreAction(
    Future<void> Function() action, {
    required String successMessage,
  }) async {
    try {
      isSaving.value = true;
      await action();
      Get.snackbar(
        'Success',
        successMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseException catch (error) {
      Get.snackbar(
        'Firestore error',
        error.message ?? 'Something went wrong.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }
}
