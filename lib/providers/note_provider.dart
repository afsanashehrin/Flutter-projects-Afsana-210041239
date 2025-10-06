import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/note_model.dart';
import '../services/sembast_service.dart';

final notesProvider =
    NotifierProvider<NoteNotifier, List<Note>>(NoteNotifier.new);

class NoteNotifier extends Notifier<List<Note>> {
  final _dbService = SembastService();

  @override
  List<Note> build() {
    _loadNotes();
    return [];
  }

  Future<void> _loadNotes() async {
    final notes = await _dbService.getNotes();
    state = notes;
  }

  Future<void> addNote(Note note) async {
    await _dbService.addNote(note);
    await _loadNotes();
  }
}
