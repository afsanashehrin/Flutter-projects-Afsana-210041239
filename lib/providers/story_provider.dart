import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/story.dart';
import '../services/hacker_news_api.dart';
import '../services/sembast_service.dart';

part 'story_provider.g.dart';

@riverpod
class StoryNotifier extends _$StoryNotifier {
  final _api = HackerNewsApi();
  final _db = SembastService();

  @override
  FutureOr<List<Story>> build(String category) async {
    // Try loading from local storage first
    final localStories = await _db.getStories();
    if (localStories.isNotEmpty) return localStories;

    // Fetch from API if empty
    final ids = await _api.fetchStoryIds(category);
    final top10 = ids.take(10);
    final stories = await Future.wait(top10.map(_api.fetchStory));
    await _db.saveStories(stories);
    return stories;
  }
}
