import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/widgets/exercise_media.dart';

const _bundled =
    'assets/filter-exercice/chest/'
    '00251101-Barbell-Bench-Press_Chest-FIX_small.png';
const _photo = 'assets/exercises/images/chest/bench-press.webp';

Future<void> _pump(
  WidgetTester tester, {
  String id = 'no-photo-yet',
  String? image,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        bundledAssetsProvider.overrideWith((ref) async => {_photo}),
      ],
      child: MaterialApp(
        home: SizedBox.square(
          dimension: 100,
          child: ExerciseMedia(
            exerciseId: id,
            image: image,
            iconAsset: 'assets/filter-exercice/chip_abs_b.svg',
          ),
        ),
      ),
    ),
  );
  // Asset loading is real I/O: let it fail outside the fake clock.
  await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
  await tester.pump();
}

Iterable<String> _assetsShown(WidgetTester tester) => tester
    .widgetList<Image>(find.byType(Image))
    .map((i) => (i.image as AssetImage).assetName);

void main() {
  testWidgets('shows the photo named after the exercise id, in any folder', (
    tester,
  ) async {
    await _pump(tester, id: 'bench-press', image: _bundled);

    expect(_assetsShown(tester), contains(_photo));
  });

  testWidgets('without a photo, shows the older bundled picture', (
    tester,
  ) async {
    await _pump(tester, image: _bundled);

    expect(_assetsShown(tester), [_bundled]);
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('without any picture, shows the muscle icon', (tester) async {
    await _pump(tester);

    expect(find.byType(Image), findsNothing);
    expect(find.byType(SvgPicture), findsOneWidget);
  });
}
