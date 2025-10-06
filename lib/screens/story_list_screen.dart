import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/news_providers.dart';
import 'story_detail_screen.dart';

class StoryListScreen extends ConsumerWidget {
  final String category;
  final String title;

  const StoryListScreen({
    super.key,
    required this.category,
    required this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
final newsAsync = ref.watch(newsProvider(category));

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: newsAsync.when(
        data: (stories) => ListView.builder(
          itemCount: stories.length,
          itemBuilder: (context, index) {
            final story = stories[index];
            return ListTile(
              title: Text(story.title),
              subtitle: Text('by ${story.by} • ${story.score ?? 0} points'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryDetailScreen(story: story),
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
