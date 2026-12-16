import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_video_dialog.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';

/// Player that never touches the platform.
class _FakeController extends VideoPlayerController {
  _FakeController({this.fail = false}) : super.asset('fake.mp4');

  final bool fail;
  bool looping = false;
  double volume = 1;
  bool disposed = false;

  @override
  Future<void> initialize() async {
    if (fail) throw Exception('cannot open');
    value = value.copyWith(
      isInitialized: true,
      size: const Size(600, 600),
      duration: const Duration(seconds: 3),
    );
  }

  @override
  Future<void> play() async => value = value.copyWith(isPlaying: true);

  @override
  Future<void> pause() async => value = value.copyWith(isPlaying: false);

  @override
  Future<void> setLooping(bool looping) async => this.looping = looping;

  @override
  Future<void> setVolume(double volume) async => this.volume = volume;

  @override
  Future<void> dispose() async {
    disposed = true;
    await super.dispose();
  }
}

Future<void> _pump(
  WidgetTester tester, {
  ExerciseVideo? video,
  _FakeController? controller,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Center(
          child: SizedBox.square(
            dimension: 72,
            child: PlayableExerciseMedia(
              video: video,
              title: 'Incline Dumbbell Press',
              controllerBuilder: (_) => controller ?? _FakeController(),
              media: const ColoredBox(color: Colors.white),
            ),
          ),
        ),
      ),
    ),
  );
}

const ExerciseVideo _video = (path: 'a.mp4', bundled: false);

void main() {
  testWidgets('no video: plain picture without play button', (tester) async {
    await _pump(tester);

    expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
    expect(find.bySemanticsLabel('Play the video tutorial'), findsNothing);
  });

  testWidgets('tapping the picture plays the video muted and looping', (
    tester,
  ) async {
    final controller = _FakeController();
    await _pump(tester, video: _video, controller: controller);

    expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
    await tester.tap(find.byType(PlayableExerciseMedia));
    await tester.pumpAndSettle();

    expect(find.byType(ExerciseVideoDialog), findsOneWidget);
    expect(find.text('Incline Dumbbell Press'), findsOneWidget);
    expect(controller.value.isPlaying, isTrue);
    expect(controller.looping, isTrue);
    expect(controller.volume, 0);
  });

  testWidgets('tapping the video pauses it; closing frees the player', (
    tester,
  ) async {
    final controller = _FakeController();
    await _pump(tester, video: _video, controller: controller);
    await tester.tap(find.byType(PlayableExerciseMedia));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(VideoPlayer));
    await tester.pump();
    expect(controller.value.isPlaying, isFalse);
    // The badge on the picture plus the one over the paused video.
    expect(find.byIcon(Icons.play_arrow_rounded), findsNWidgets(2));

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(ExerciseVideoDialog), findsNothing);
    expect(controller.disposed, isTrue);
  });

  testWidgets('an unreadable video shows a message', (tester) async {
    await _pump(
      tester,
      video: _video,
      controller: _FakeController(fail: true),
    );
    await tester.tap(find.byType(PlayableExerciseMedia));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't play the video."), findsOneWidget);
  });
}
