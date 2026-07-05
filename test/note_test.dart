import 'package:flutter_test/flutter_test.dart';
import 'package:notes_management_app/models/note.dart';

void main() {
  test('copyWith returns a note with updated fields', () {
    const note = Note(
      id: 'note-id',
      title: 'Original title',
      description: 'Original description',
    );

    final updatedNote = note.copyWith(title: 'Updated title');

    expect(updatedNote.id, 'note-id');
    expect(updatedNote.title, 'Updated title');
    expect(updatedNote.description, 'Original description');
  });
}
