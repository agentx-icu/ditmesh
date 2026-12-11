part of 'member_location_map.dart';

class _MapCity {
  const _MapCity(
    this.longitude,
    this.latitude,
    this.name,
    this.zh,
    this.zhHant,
  );

  final double longitude;
  final double latitude;
  final String name;
  final String? zh;
  final String? zhHant;

  String localizedName(Locale locale) {
    if (locale.languageCode != 'zh') return name;
    final traditional =
        locale.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
    return (traditional ? zhHant ?? zh : zh) ?? name;
  }
}

class _MapGeography {
  const _MapGeography(this.land, this.cities);

  static final _bundles = Expando<Future<_MapGeography?>>();
  final Path land;
  final List<_MapCity> cities;

  static Future<_MapGeography?> load(AssetBundle bundle) =>
      _bundles[bundle] ??= _read(bundle);

  static Future<_MapGeography?> _read(AssetBundle bundle) async {
    try {
      final data =
          jsonDecode(
                await bundle.loadString('assets/member_location_map_data.json'),
              )
              as Map<String, dynamic>;
      final scale = data['scale'] as int;
      final path = Path()..fillType = PathFillType.evenOdd;
      for (final ring in (data['land'] as List).cast<List<dynamic>>()) {
        if (ring.length < 6) continue;
        path.moveTo(ring[0] / scale, -ring[1] / scale);
        for (var i = 2; i + 1 < ring.length; i += 2) {
          path.lineTo(ring[i] / scale, -ring[i + 1] / scale);
        }
        path.close();
      }
      final cities = <_MapCity>[
        for (final city in (data['cities'] as List).cast<List<dynamic>>())
          _MapCity(city[0] / scale, city[1] / scale, city[2], city[3], city[4]),
      ];
      return _MapGeography(path, cities);
    } on Exception {
      // The grid and member markers still work if the basemap is unavailable.
      return null;
    }
  }
}

class _MemberMapPainter extends CustomPainter {
  const _MemberMapPainter(
    this.camera,
    this.geography,
    this.colors,
    this.locale,
    this.occupied,
  );

  final _MapCamera camera;
  final _MapGeography? geography;
  final ColorScheme colors;
  final Locale locale;
  final List<Rect> occupied;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.save();
    canvas.clipRect(bounds);
    canvas.drawRect(
      bounds,
      Paint()
        ..color = Color.alphaBlend(
          colors.primary.withValues(alpha: 0.14),
          colors.surfaceContainerLow,
        ),
    );

    final data = geography;
    if (data != null) {
      final land = Paint()..color = colors.surface;
      final scaleY = 1 / camera.degreesPerPixel;
      final scaleX = camera.longitudeScale * scaleY;
      for (final wrap in const [-360, 0, 360]) {
        canvas.save();
        canvas.translate(
          size.width / 2 + (wrap - camera.longitude) * scaleX,
          size.height / 2 + camera.latitude * scaleY,
        );
        canvas.scale(scaleX, scaleY);
        canvas.drawPath(data.land, land);
        canvas.restore();
      }
    }
    _drawGrid(canvas, size);
    if (data != null) _drawCities(canvas, size, data);
    canvas.restore();
  }

  void _drawGrid(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = colors.outline.withValues(alpha: 0.18)
      ..strokeWidth = 0.7;
    final span = camera.degreesPerPixel * size.shortestSide;
    const steps = <double>[0.001, 0.005, 0.01, 0.05, 0.25, 1, 5, 15, 45, 90];
    final step = steps.firstWhere((step) => step >= span / 5, orElse: () => 90);
    final vertical = camera.degreesPerPixel * size.height / 2;
    final bottom = math.max(-90.0, camera.latitude - vertical);
    final top = math.min(90.0, camera.latitude + vertical);
    for (var lat = (bottom / step).ceil() * step; lat <= top; lat += step) {
      final y = camera.project(lat, camera.longitude, size).dy;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final horizontal = math.min(
      180.0,
      camera.degreesPerPixel * size.width / (camera.longitudeScale * 2),
    );
    final lonStep = steps.firstWhere(
      (value) => value >= horizontal / 8,
      orElse: () => 90,
    );
    final from = camera.longitude - horizontal;
    final to = camera.longitude + horizontal;
    for (
      var lon = (from / lonStep).ceil() * lonStep;
      lon <= to;
      lon += lonStep
    ) {
      final x = camera.project(camera.latitude, lon, size).dx;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
  }

  void _drawCities(Canvas canvas, Size size, _MapGeography data) {
    final bounds = (Offset.zero & size).deflate(5);
    final labels = <Rect>[];
    final dotPaint = Paint()..color = colors.onSurfaceVariant;
    for (final city in data.cities) {
      final point = camera.project(city.latitude, city.longitude, size);
      if (!bounds.contains(point)) continue;
      if (labels.any((label) => label.inflate(13).contains(point))) continue;
      final label = TextPainter(
        text: TextSpan(
          text: city.localizedName(locale),
          style: TextStyle(fontSize: 10, color: colors.onSurfaceVariant),
        ),
        maxLines: 1,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 110);
      final dot = Rect.fromCircle(center: point, radius: 2);
      if (!occupied.any(dot.overlaps)) {
        for (final offset in [
          const Offset(4, -7),
          Offset(-label.width - 4, -7),
          Offset(-label.width / 2, -label.height - 4),
          Offset(-label.width / 2, 4),
        ]) {
          final place = (point + offset) & label.size;
          if (!bounds.contains(place.topLeft) ||
              !bounds.contains(place.bottomRight) ||
              occupied.any(place.overlaps) ||
              labels.any((existing) => existing.inflate(4).overlaps(place))) {
            continue;
          }
          canvas.drawCircle(point, 1.7, dotPaint);
          label.paint(canvas, place.topLeft);
          labels.add(place);
          break;
        }
      }
      label.dispose();
      if (labels.length >= 18) break;
    }
  }

  @override
  bool shouldRepaint(_MemberMapPainter oldDelegate) =>
      oldDelegate.camera.latitude != camera.latitude ||
      oldDelegate.camera.longitude != camera.longitude ||
      oldDelegate.camera.degreesPerPixel != camera.degreesPerPixel ||
      oldDelegate.geography != geography ||
      oldDelegate.colors != colors ||
      oldDelegate.locale != locale ||
      !listEquals(oldDelegate.occupied, occupied);
}
