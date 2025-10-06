import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/story_model.dart';
import '../providers/comment_providers.dart';
import 'package:url_launcher/url_launcher.dart';

class StoryDetailScreen extends ConsumerWidget {
  final StoryModel story;
  const StoryDetailScreen({super.key, required this.story});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Safe handling if kids (comments) are null
    final commentIds = story.kids ?? [];
    final commentsAsync = ref.watch(commentsProvider(commentIds));

    return Scaffold(
      appBar: AppBar(title: Text(story.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              story.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('By: ${story.by}'),
            Text('Score: ${story.score}'),
            Text('Comments: ${story.descendants ?? 0}'),
            const SizedBox(height: 12),

            // Open in browser button
            if (story.url != null && story.url!.isNotEmpty)
              ElevatedButton(
                onPressed: () async {
                  final uri = Uri.parse(story.url!);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Could not open URL')),
                    );
                  }
                },
                child: const Text('Open in Browser'),
              ),

            const Divider(height: 32),

            const Text(
              'Comments:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            // Show comments list
            commentsAsync.when(
              data: (comments) => comments.isEmpty
                  ? const Text('No comments yet.')
                  : Column(
                      children: comments.map((c) {
                        final text = c.text?.replaceAll(RegExp(r'<[^>]*>'), '') ?? '';
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '@${c.by}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(text.isNotEmpty ? text : '[empty comment]'),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
            ),
          ],
        ),
      ),
    );
  }
}
