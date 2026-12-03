import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ditmesh/ui/chat/member_location_map.dart';

Widget _host(
  List<MemberMapPoint> points, {
  ValueChanged<MemberMapPoint>? onSelected,
  String? selectedId,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 560,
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
    await tester.tap(overlapping);
    await tester.pumpWidget(
      _host(points, onSelected: onSelected, selectedId: selected.last),
    );
    await tester.tap(overlapping);
    expect(selected, ['Alice', 'Bob']);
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
      await tester.tap(find.byTooltip('Zoom out'));
      await tester.pump();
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
    },
  );
}
