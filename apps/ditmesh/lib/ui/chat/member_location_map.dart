import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

part 'member_map_basemap.dart';
part 'member_map_labels.dart';

class MemberMapPoint {
  const MemberMapPoint({
    required this.id,
    required this.label,
    required this.latitude,
    required this.longitude,
    this.live = false,
  });

  final String id;
  final String label;
  final double latitude;
  final double longitude;
  final bool live;

  bool get isValid =>
      latitude.isFinite &&
      longitude.isFinite &&
      latitude.abs() <= 90 &&
      longitude.abs() <= 180;
}

/// Displays locations already received by the current conversation. The
/// basemap ships with the app, so viewing or moving the map uses no network.
class MemberLocationMap extends StatefulWidget {
  const MemberLocationMap({
    super.key,
    required this.points,
    required this.fitLabel,
    required this.semanticLabel,
    this.onSelected,
    this.selectedId,
    this.zoomInLabel = 'Zoom in',
    this.zoomOutLabel = 'Zoom out',
  });

  final List<MemberMapPoint> points;
  final String fitLabel;
  final String semanticLabel;
  final ValueChanged<MemberMapPoint>? onSelected;
  final String? selectedId;
  final String zoomInLabel;
  final String zoomOutLabel;

  @override
  State<MemberLocationMap> createState() => _MemberLocationMapState();
}

class _MemberLocationMapState extends State<MemberLocationMap> {
  Future<_MapGeography?>? _geography;
  AssetBundle? _assets;
  _MapCamera? _camera;
  _MapCamera? _gestureCamera;
  Offset? _gestureOrigin;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final assets = DefaultAssetBundle.of(context);
    if (!identical(assets, _assets)) {
      _assets = assets;
      _geography = _MapGeography.load(assets);
    }
  }

  @override
  Widget build(BuildContext context) {
    final points = widget.points.where((point) => point.isValid).toList();
    final colors = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(
          constraints.hasBoundedWidth ? constraints.maxWidth : 360,
          constraints.hasBoundedHeight ? constraints.maxHeight : 320,
        );
        if (size.isEmpty) return const SizedBox.shrink();
        final camera = _camera ?? _MapCamera.fit(points, size);
        final markers = _placedMarkers(points, camera, size);
        final placement = _placeMarkerLabels(
          context,
          markers,
          size,
          selectedId: widget.selectedId,
        );
        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: widget.semanticLabel,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent && event.scrollDelta.dy != 0) {
                  GestureBinding.instance.pointerSignalResolver.register(
                    event,
                    (_) => _zoom(
                      camera,
                      size,
                      event.localPosition,
                      math.exp(-event.scrollDelta.dy / 400),
                    ),
                  );
                }
              },
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onScaleStart: (details) {
                  _gestureCamera = camera;
                  _gestureOrigin = details.localFocalPoint;
                },
                onScaleUpdate: (details) {
                  final start = _gestureCamera;
                  final origin = _gestureOrigin;
                  if (start == null || origin == null) return;
                  setState(() {
                    _camera = start.move(
                      size,
                      from: origin,
                      to: details.localFocalPoint,
                      factor: details.scale,
                    );
                  });
                },
                child: SizedBox.fromSize(
                  size: size,
                  child: Stack(
                    clipBehavior: Clip.hardEdge,
                    fit: StackFit.expand,
                    children: [
                      FutureBuilder<_MapGeography?>(
                        future: _geography,
                        builder: (context, snapshot) => CustomPaint(
                          painter: _MemberMapPainter(
                            camera,
                            snapshot.data,
                            colors,
                            locale,
                            placement.occupied,
                          ),
                        ),
                      ),
                      for (final label in placement.labels) label.build(colors),
                      for (final marker in markers)
                        Positioned.fromRect(
                          rect: marker.bounds,
                          child: _marker(marker, colors),
                        ),
                      PositionedDirectional(
                        top: 8,
                        end: 8,
                        child: Material(
                          elevation: 1,
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: widget.zoomInLabel,
                                icon: const Icon(Icons.add),
                                onPressed: () => _zoom(
                                  camera,
                                  size,
                                  size.center(Offset.zero),
                                  2,
                                ),
                              ),
                              IconButton(
                                tooltip: widget.zoomOutLabel,
                                icon: const Icon(Icons.remove),
                                onPressed: () => _zoom(
                                  camera,
                                  size,
                                  size.center(Offset.zero),
                                  0.5,
                                ),
                              ),
                              IconButton(
                                tooltip: widget.fitLabel,
                                icon: const Icon(Icons.fit_screen_outlined),
                                onPressed: () => setState(() => _camera = null),
                              ),
                            ],
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        bottom: 5,
                        start: 6,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.surface.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 2,
                            ),
                            child: Text(
                              _mapSourceName,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _zoom(_MapCamera camera, Size size, Offset at, double factor) {
    setState(() {
      _camera = camera.move(size, from: at, to: at, factor: factor);
    });
  }

  Widget _marker(_PlacedMarker marker, ColorScheme colors) {
    final selected = marker.points.indexWhere(
      (point) => point.id == widget.selectedId,
    );
    final point = selected < 0 ? marker.points.first : marker.points[selected];
    final label = marker.points.map((point) => point.label).join(', ');
    final background = selected >= 0
        ? colors.primary
        : point.live
        ? colors.tertiaryContainer
        : colors.surface;
    final foreground = selected >= 0
        ? colors.onPrimary
        : point.live
        ? colors.onTertiaryContainer
        : colors.primary;
    final callback = widget.onSelected;
    return Semantics(
      selected: selected >= 0,
      child: Material(
        shape: CircleBorder(
          side: BorderSide(color: colors.outline.withValues(alpha: 0.65)),
        ),
        color: background,
        elevation: 2,
        child: IconButton(
          tooltip: label,
          style: IconButton.styleFrom(foregroundColor: foreground),
          onPressed: callback == null
              ? null
              : () => callback(
                  marker.points[(selected + 1) % marker.points.length],
                ),
          icon: marker.points.length > 1
              ? Text(
                  '${marker.points.length}',
                  style: TextStyle(
                    color: foreground,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : Icon(point.live ? Icons.location_on : Icons.place_outlined),
        ),
      ),
    );
  }
}

class _PlacedMarker {
  _PlacedMarker(this.anchor, MemberMapPoint point) : points = [point];

  final Offset anchor;
  final List<MemberMapPoint> points;

  Rect get bounds => Rect.fromCenter(center: anchor, width: 44, height: 44);
}

List<_PlacedMarker> _placedMarkers(
  List<MemberMapPoint> points,
  _MapCamera camera,
  Size size,
) {
  final markers = <_PlacedMarker>[];
  final visible = Offset.zero & size;
  for (final point in points) {
    final position = camera.project(point.latitude, point.longitude, size);
    if (!visible.contains(position)) continue;
    final nearby = markers
        .where((marker) => (position - marker.anchor).distanceSquared < 44 * 44)
        .firstOrNull;
    if (nearby == null) {
      markers.add(_PlacedMarker(position, point));
    } else {
      nearby.points.add(point);
    }
  }
  return markers;
}

double _wrapLongitude(double degrees) => (degrees + 180) % 360 - 180;

class _MapCamera {
  const _MapCamera(this.latitude, this.longitude, this.degreesPerPixel);

  final double latitude;
  final double longitude;
  final double degreesPerPixel;

  double get longitudeScale =>
      math.max(0.15, math.cos(latitude * math.pi / 180));

  factory _MapCamera.fit(List<MemberMapPoint> points, Size size) {
    if (points.isEmpty) {
      return _MapCamera(15, 0, math.max(360 / size.width, 180 / size.height));
    }
    final longitudes = points.map((point) => point.longitude % 360).toList()
      ..sort();
    var gap = -1.0;
    var start = longitudes.first;
    for (var i = 0; i < longitudes.length; i++) {
      final next = i + 1 < longitudes.length
          ? longitudes[i + 1]
          : longitudes.first + 360;
      final length = next - longitudes[i];
      if (length > gap) {
        gap = length;
        start = next;
      }
    }
    final span = 360 - gap;
    final minLat = points.map((point) => point.latitude).reduce(math.min);
    final maxLat = points.map((point) => point.latitude).reduce(math.max);
    final latitude = (maxLat + minLat) / 2;
    final longitude = _wrapLongitude(start + span / 2);
    final width = math.max(size.width * 0.62, 1);
    final height = math.max(size.height * 0.68, 1);
    final projection = _MapCamera(latitude, longitude, 1);
    final degrees = math.max(
      math.max(span * projection.longitudeScale, 0.7) / width,
      math.max(maxLat - minLat, 0.7) / height,
    );
    return _MapCamera(latitude, longitude, degrees);
  }

  Offset project(double lat, double lon, Size size) => Offset(
    size.width / 2 +
        _wrapLongitude(lon - longitude) * longitudeScale / degreesPerPixel,
    size.height / 2 - (lat - latitude) / degreesPerPixel,
  );

  _MapCamera move(
    Size size, {
    required Offset from,
    required Offset to,
    required double factor,
  }) {
    final center = size.center(Offset.zero);
    final zoom = (degreesPerPixel / factor)
        .clamp(0.000002, math.max(360 / size.width, 180 / size.height))
        .toDouble();
    final anchorLat = latitude - (from.dy - center.dy) * degreesPerPixel;
    final anchorLon =
        longitude + (from.dx - center.dx) * degreesPerPixel / longitudeScale;
    final nextLat = (anchorLat + (to.dy - center.dy) * zoom)
        .clamp(-90.0, 90.0)
        .toDouble();
    final nextScale = _MapCamera(nextLat, longitude, zoom).longitudeScale;
    final nextLon = anchorLon - (to.dx - center.dx) * zoom / nextScale;
    return _MapCamera(nextLat, _wrapLongitude(nextLon), zoom);
  }
}
