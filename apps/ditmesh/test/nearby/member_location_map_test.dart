import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ditmesh/ui/chat/member_location_map.dart';

Widget _host(
  List<MemberMapPoint> points, {
  ValueChanged<MemberMapPoint>? onSelected,
  String? selectedId,
  double width = 560,
  double textScale = 1,
}) {
  return MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: width,
          height: 320,
          child: MemberLocationMap(
            points: points,
            fitLabel: 'Fit all members',
            semanticLabel: 'Group member map',
            onSelected: onSelected,
            selectedId: selectedId,
          ),
        ),
      ),
    ),
  );
}

MemberMapPoint _point(String name, double latitude, double longitude) {
  return MemberMapPoint(
    id: name,
    label: name,
    latitude: latitude,
    longitude: longitude,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'shipped basemap contains real land and localized city labels',
    () async {
      final asset = await rootBundle.loadString(
        'assets/member_location_map_data.json',
      );
      final map = jsonDecode(asset) as Map<String, dynamic>;
      expect(
        map['land'],
        isA<List>().having((land) => land.length, 'rings', greaterThan(100)),
      );
      expect(
        (map['cities'] as List).cast<List<dynamic>>(),
        contains(predicate<List<dynamic>>((city) => city[3] == '北京')),
      );
    },
  );

  testWidgets('fit spans the short way across the date line', (tester) async {
    await tester.pumpWidget(
      _host([
        _point('West', 1, -179.8),
        _point('East', 1, 179.8),
      ], onSelected: (_) {}),
    );
    final west = tester.getCenter(find.byTooltip('West'));
    final east = tester.getCenter(find.byTooltip('East'));
    final map = tester.getRect(find.byType(MemberLocationMap));

    expect(east.dx, lessThan(map.center.dx));
    expect(west.dx, greaterThan(map.center.dx));
    expect((west.dx - east.dx).abs(), lessThan(map.width * 0.65));
    expect(west.dy, closeTo(east.dy, 0.01));
  });

  testWidgets('members sharing a coordinate can each be selected', (
    tester,
  ) async {
    final points = [_point('Alice', 40, -74), _point('Bob', 40, -74)];
    final selected = <String>[];
    void onSelected(MemberMapPoint point) => selected.add(point.id);

    await tester.pumpWidget(_host(points, onSelected: onSelected));
    final overlapping = find.byTooltip('Alice, Bob');
    expect(find.text('Alice, Bob'), findsOneWidget);
    await tester.tap(overlapping);
    await tester.pumpWidget(
      _host(points, onSelected: onSelected, selectedId: selected.last),
    );
    expect(find.text('Alice'), findsOneWidget);
    await tester.tap(overlapping);
    expect(selected, ['Alice', 'Bob']);
  });

  testWidgets('shows member names on the map before selection', (tester) async {
    await tester.pumpWidget(
      _host([
        _point('陈亮', 39.12, 116.23),
        _point('林小雨', 31.35, 121.46),
      ], onSelected: (_) {}),
    );

    expect(find.text('陈亮'), findsOneWidget);
    expect(find.text('林小雨'), findsOneWidget);
    expect(find.byTooltip('陈亮').hitTestable(), findsOneWidget);
    expect(find.byTooltip('林小雨').hitTestable(), findsOneWidget);
  });

  testWidgets('long names have bounded labels and keep tappable pins', (
    tester,
  ) async {
    final points = List.generate(
      4,
      (i) => _point('Member $i with a deliberately long name', 1, i * 3.0),
    );
    final selected = <String>[];
    await tester.pumpWidget(
      _host(
        points,
        width: 240,
        textScale: 1.6,
        selectedId: points[2].id,
        onSelected: (point) => selected.add(point.id),
      ),
    );

    final map = tester.getRect(find.byType(MemberLocationMap));
    final labels = <Rect>[];
    final pins = [for (final point in points) find.byTooltip(point.label)];
    expect(find.text(points[2].label), findsOneWidget);
    for (final point in points) {
      final finder = find.text(point.label);
      if (finder.evaluate().isEmpty) continue;
      final label = tester.widget<Text>(finder);
      final rect = tester.getRect(finder);
      expect(label.maxLines, 1);
      expect(label.overflow, TextOverflow.ellipsis);
      expect(rect.width, lessThan(map.width / 2));
      expect(
        map.contains(rect.topLeft) && map.contains(rect.bottomRight),
        isTrue,
      );
      expect(labels.any(rect.overlaps), isFalse);
      expect(pins.map(tester.getRect).any(rect.overlaps), isFalse);
      labels.add(rect);
    }
    expect(labels, hasLength(greaterThan(1)));
    for (final pin in pins) {
      expect(pin.hitTestable(), findsOneWidget);
      expect(tester.getSize(pin), const Size(44, 44));
      await tester.tap(pin);
    }
    expect(selected, points.map((point) => point.id));
  });

  testWidgets(
    'fit restores markers after zoom and invalid coordinates are ignored',
    (tester) async {
      await tester.pumpWidget(
        _host([
          _point('First', 30, 10),
          _point('Second', 30, 11),
          _point('Invalid', double.nan, 0),
        ], onSelected: (_) {}),
      );
      expect(find.byTooltip('Invalid'), findsNothing);
      final first = tester.getCenter(find.byTooltip('First'));
      final second = tester.getCenter(find.byTooltip('Second'));
      final secondLabel = find.text('Second');
      final fittedLabel = tester.getCenter(secondLabel);
      await tester.tap(find.byTooltip('Zoom out'));
      await tester.pump();
      expect(tester.getCenter(secondLabel).dx, lessThan(fittedLabel.dx));
      expect(
        (tester.getCenter(find.byTooltip('First')) -
                tester.getCenter(find.byTooltip('Second')))
            .distance,
        lessThan((first - second).distance),
      );
      await tester.tap(find.byTooltip('Fit all members'));
      await tester.pump();
      expect(
        tester.getCenter(find.byTooltip('First')).dx,
        closeTo(first.dx, 0.01),
      );
      expect(
        tester.getCenter(find.byTooltip('Second')).dx,
        closeTo(second.dx, 0.01),
      );
      expect(tester.getCenter(secondLabel).dx, closeTo(fittedLabel.dx, 0.01));
    },
  );
}
