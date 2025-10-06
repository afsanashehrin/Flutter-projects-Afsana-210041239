import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/hacker_news_api.dart';
import '../models/comment_model.dart';

part 'comment_providers.g.dart';

@riverpod
Future<List<CommentModel>> comments(CommentsRef ref, List<int> commentIds) async {
  final api = HackerNewsApi();
  final comments = await Future.wait(
    commentIds.map((id) async {
      final data = await api.fetchComment(id);
      return CommentModel.fromJson(data);
    }),
  );
  return comments;
}
