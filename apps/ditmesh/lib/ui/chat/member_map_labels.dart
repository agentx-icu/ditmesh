part of 'member_location_map.dart';

const _mapSourceName = 'Natural Earth';
const _labelPadding = EdgeInsets.symmetric(horizontal: 6, vertical: 3);

class _MarkerLabel {
  const _MarkerLabel(this.text, this.bounds, this.style, this.selected);

  final String text;
  final Rect bounds;
  final TextStyle style;
  final bool selected;

  Widget build(ColorScheme colors) => Positioned.fromRect(
    rect: bounds,
    child: IgnorePointer(
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? colors.primary : colors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? colors.primary : colors.outlineVariant,
            ),
          ),
          child: Padding(
            padding: _labelPadding,
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style.copyWith(
                color: selected ? colors.onPrimary : colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

({List<_MarkerLabel> labels, List<Rect> occupied}) _placeMarkerLabels(
  BuildContext context,
  List<_PlacedMarker> markers,
  Size viewport, {
  required String? selectedId,
}) {
  const margin = 6.0;
  const gap = 4.0;
  final maxTextWidth =
      math.min(144.0, viewport.width * 0.45) - _labelPadding.horizontal;
  if (maxTextWidth <= 0) return (labels: const [], occupied: const []);

  final frame = (Offset.zero & viewport).deflate(margin);
  final theme = Theme.of(context).textTheme;
  final defaultStyle = DefaultTextStyle.of(context).style;
  final style = defaultStyle
      .merge(theme.labelMedium)
      .copyWith(fontWeight: FontWeight.w600);
  final direction = Directionality.of(context);
  final rtl = direction == TextDirection.rtl;
  final locale = Localizations.localeOf(context);
  final scaler = MediaQuery.textScalerOf(context);

  Size measure(String text, TextStyle style, {double width = double.infinity}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: direction,
      locale: locale,
      textScaler: scaler,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: width);
    final size = painter.size;
    painter.dispose();
    return size;
  }

  final attribution = measure(
    _mapSourceName,
    defaultStyle.merge(theme.labelSmall),
  );
  final occupied = [
    for (final marker in markers) marker.bounds.inflate(2),
    Rect.fromLTWH(rtl ? 8 : viewport.width - 60, 8, 52, 152),
    Rect.fromLTWH(
      rtl ? viewport.width - attribution.width - 16 : 6,
      viewport.height - attribution.height - 9,
      attribution.width + 10,
      attribution.height + 4,
    ),
  ];
  final selectedMarker = markers
      .where((marker) => marker.points.any((point) => point.id == selectedId))
      .firstOrNull;
  final labels = <_MarkerLabel>[];
  for (final marker in [
    ?selectedMarker,
    ...markers.where((marker) => marker != selectedMarker),
  ]) {
    final selected = identical(marker, selectedMarker);
    final text =
        (selected
                ? marker.points
                      .firstWhere((point) => point.id == selectedId)
                      .label
                : marker.points.map((point) => point.label).join(', '))
            .trim();
    if (text.isEmpty) continue;
    final nameParts = measure(text, style, width: maxTextWidth);
    final width = nameParts.width.ceilToDouble() + _labelPadding.horizontal;
    final height = nameParts.height.ceilToDouble() + _labelPadding.vertical;
    if (width > frame.width || height > frame.height) continue;

    final pin = marker.bounds;
    final centeredLeft = pin.center.dx - width / 2;
    final centeredTop = pin.center.dy - height / 2;
    for (final offset in [
      Offset(centeredLeft, pin.bottom + gap),
      Offset(centeredLeft, pin.top - height - gap),
      Offset(rtl ? pin.left - width - gap : pin.right + gap, centeredTop),
      Offset(rtl ? pin.right + gap : pin.left - width - gap, centeredTop),
    ]) {
      final bounds = Rect.fromLTWH(
        offset.dx.clamp(frame.left, frame.right - width),
        offset.dy.clamp(frame.top, frame.bottom - height),
        width,
        height,
      );
      if (occupied.any(bounds.overlaps)) continue;
      labels.add(_MarkerLabel(text, bounds, style, selected));
      occupied.add(bounds.inflate(2));
      break;
    }
  }
  return (labels: labels, occupied: occupied);
}
