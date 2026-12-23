import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

void main() {
  testWidgets('pinch zoom works inside the image gallery', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          height: 320,
          child: PhotoViewGallery.builder(
            itemCount: 1,
            builder: (context, index) =>
                PhotoViewGalleryPageOptions.customChild(
                  child: const ColoredBox(color: Colors.amber),
                  childSize: const Size(320, 320),
                  initialScale: 1.0,
                  minScale: 1.0,
                  maxScale: 4.0,
                ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final photoFinder = find.byType(PhotoView).first;
    final transformFinder = find
        .descendant(of: photoFinder, matching: find.byType(Transform))
        .first;
    final beforeScale = tester
        .widget<Transform>(transformFinder)
        .transform
        .getMaxScaleOnAxis();
    final imageRect = tester.getRect(photoFinder);
    final firstTouch = await tester.startGesture(
      imageRect.center - const Offset(40, 0),
      pointer: 1,
    );
    final secondTouch = await tester.startGesture(
      imageRect.center + const Offset(40, 0),
      pointer: 2,
    );

    await tester.pump();
    await firstTouch.moveBy(const Offset(-30, 0));
    await secondTouch.moveBy(const Offset(30, 0));
    await tester.pump();

    final afterScale = tester
        .widget<Transform>(transformFinder)
        .transform
        .getMaxScaleOnAxis();

    await firstTouch.up();
    await secondTouch.up();
    await tester.pump(const Duration(milliseconds: 50));
    expect(afterScale, greaterThan(beforeScale));
  });
}
