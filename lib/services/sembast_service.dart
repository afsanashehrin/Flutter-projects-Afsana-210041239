import 'package:sembast/sembast.dart';
import 'package:sembast_web/sembast_web.dart';
import '../models/story_model.dart';

class SembastService {
  final _dbName = 'stories.db';
  final _store = intMapStoreFactory.store('stories');

  Future<Database> get _db async {
    final db = await databaseFactoryWeb.openDatabase(_dbName);
    return db;
  }

  Future<void> saveStories(List<StoryModel> stories) async {
    final db = await _db;
    await _store.delete(db);
    await _store.addAll(db, stories.map((s) => s.toJson()).toList());
  }

  Future<List<StoryModel>> getStories() async {
    final db = await _db;
    final snapshots = await _store.find(db);
    return snapshots.map((snap) => StoryModel.fromJson(snap.value)).toList();
  }
}
