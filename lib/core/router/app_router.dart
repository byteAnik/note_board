import 'package:go_router/go_router.dart';
import 'package:notic_board_app/features/note_book/presentation/screens/note_book_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// The app is one screen; notices open in place, so there is no detail route.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const NoteBookScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
