import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/story_model.dart';
import '../services/hacker_news_api.dart';

/// Provider for the HackerNewsApi service
final hackerNewsApiProvider = Provider<HackerNewsApi>((ref) {
  return HackerNewsApi();
});

/// FutureProviderFamily allows you to pass a category like 'topstories', 'newstories', or 'beststories'
final newsProvider = FutureProvider.family<List<StoryModel>, String>((ref, category) async {
  final api = ref.watch(hackerNewsApiProvider);

  // Fetch story IDs for the category
  final ids = await api.fetchStoryIds(category);

  // Get the first 20 stories for performance
  final top20 = ids.take(20).toList();

  // Fetch each story in parallel
  final stories = await Future.wait(top20.map((id) => api.fetchStory(id)));

  // Sort stories by score (optional)
  stories.sort((a, b) => b.score.compareTo(a.score));

  return stories;
});
