import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart'; // For mobile/desktop
import 'package:sembast_web/sembast_web.dart'; // For web
import 'package:path_provider/path_provider.dart';
import '../providers/note_model.dart'; // adjust path if needed

class SembastService {
  static const _storeName = 'notes';
  final _store = intMapStoreFactory.store(_storeName);
  Database? _db;

  Future<Database> get _database async {
    if (_db == null) {
      if (kIsWeb) {
        // Use IndexedDB in web
        _db = await databaseFactoryWeb.openDatabase('notes.db');
      } else {
        // Use file system on mobile/desktop
        final dir = await getApplicationDocumentsDirectory();
        final dbPath = '${dir.path}/notes.db';
        _db = await databaseFactoryIo.openDatabase(dbPath);
      }
    }
    return _db!;
  }

  // Add a note
  Future<void> addNote(Note note) async {
    final db = await _database;
    await _store.add(db, note.toMap());
  }

  // Get all notes
  Future<List<Note>> getNotes() async {
    final db = await _database;
    final records = await _store.find(db);
    return records.map((r) => Note.fromMap(r.value, r.key)).toList();
  }
}
