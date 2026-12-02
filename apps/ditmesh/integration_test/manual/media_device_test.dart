// Opt-in native camera and acoustic playback/capture verification.
// Run with flutter test integration_test/manual/media_device_test.dart -d macos
// --dart-define=DITMESH_MEDIA_DEVICE_TEST=true.
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/ui/contacts/add_friend_sheet.dart';
import 'package:ditmesh/ui/contacts/qr_scan_page.dart';
import 'package:ditmesh/ui/contacts/tox_id.dart';
import 'package:ditmesh/ui/listen/record_pcm_source.dart';
import 'package:ditmesh/ui/listen/workbench/workbench_controller.dart';
import 'package:ditmesh_chat_api/testing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:morse_dsp/morse_dsp.dart';
import 'package:morse_io/morse_io.dart';

const _enabled = bool.fromEnvironment('DITMESH_MEDIA_DEVICE_TEST');
const _qrAddress = String.fromEnvironment('DITMESH_MEDIA_QR_ADDRESS');
const _selectedRoute = bool.fromEnvironment('DITMESH_MEDIA_AUDIO_ROUTE_TEST');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  if (_selectedRoute) {
    binding.shouldPropagateDevicePointerEvents = true;
    _testSelectedRoute();
    return;
  }

  testWidgets('the scanner releases and reopens the native preview', (
    tester,
  ) async {
    final service = FakeChatService();
    addTearDown(service.dispose);
    final nativeStops = _observeCameraStops(tester);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => FilledButton(
              onPressed: () => showAddFriendSheet(context, service: service),
              child: const Text('Open add contact'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open add contact'));
    await tester.pumpAndSettle();
    final strings = S.of(tester.element(find.byType(AddFriendForm)));
    final scan = find.text(strings.chatScanQr);
    final camera = find.byType(MobileScanner);
    final preview = find.descendant(of: camera, matching: find.byType(Texture));

    Future<bool Function()> openPreview() async {
      await tester.ensureVisible(scan);
      await tester.tap(scan);
      await tester.pump();
      expect(find.byType(QrScanPage), findsOneWidget);
      await _waitFor(
        tester,
        () => preview.evaluate().isNotEmpty,
        reason: 'Native camera preview did not start.',
      );
      expect(find.byType(QrScanErrorView), findsNothing);
      final controller = tester.widget<MobileScanner>(camera).controller!;
      expect(controller.value.isRunning, isTrue);
      var disposed = false;
      final subscription = controller.barcodes.listen(
        (_) {},
        onDone: () => disposed = true,
      );
      addTearDown(subscription.cancel);
      return () => disposed;
    }

    final isDisposed = await openPreview();
    final stopsAtOpen = nativeStops();
    debugPrint('MEDIA_CAMERA_EVIDENCE preview=true');

    if (_qrAddress.isEmpty) {
      await tester.pageBack();
    } else {
      await _waitFor(
        tester,
        () => find.byType(QrScanPage).evaluate().isEmpty,
        timeout: const Duration(minutes: 2),
        reason: 'The expected QR code did not close the scanner.',
      );
      final id = tester
          .widget<EditableText>(
            find
                .descendant(
                  of: find.byType(AddFriendForm),
                  matching: find.byType(EditableText),
                )
                .first,
          )
          .controller
          .text;
      expect(isValidToxId(id), isTrue);
      expect(
        service.outgoingFriendRequests.isEmpty,
        isTrue,
        reason: 'Scanning must not send a friend request.',
      );
      debugPrint('MEDIA_CAMERA_EVIDENCE decodedValidToxId=true');
      expect(
        id == _qrAddress,
        isTrue,
        reason: 'The scanned Tox ID did not match the synthetic QR fixture.',
      );
      debugPrint('MEDIA_CAMERA_EVIDENCE toxQrPopulated=true');
    }
    Future<void> checkRelease(
      int previousStops,
      bool Function() disposed,
    ) async {
      await _waitFor(
        tester,
        () => nativeStops() > previousStops && disposed(),
        reason:
            'The camera did not acknowledge stop and dispose its controller.',
      );
      await tester.pumpAndSettle();
      expect(preview, findsNothing);
      expect(find.byType(AddFriendForm), findsOneWidget);
    }

    await checkRelease(stopsAtOpen, isDisposed);
    debugPrint(
      'MEDIA_CAMERA_EVIDENCE nativeStopped=true controllerDisposed=true',
    );
    if (_qrAddress.isEmpty) {
      final isDisposedAgain = await openPreview();
      final beforeSecondStop = nativeStops();
      await tester.pageBack();
      await checkRelease(beforeSecondStop, isDisposedAgain);
      debugPrint('MEDIA_CAMERA_EVIDENCE previewReopened=true');
    }
  }, skip: !_enabled);

  testWidgets(
    'the system microphone captures the tone played by the speaker',
    (tester) async {
      const sampleRate = 48000;
      const toneHz = 731.0;
      const length = Duration(seconds: 2);
      final source = RecordPcmSource();
      final detector = GoertzelDetector(
        frequencyHz: toneHz,
        sampleRate: sampleRate,
      );
      final player = SoloudClipPlayer();
      addTearDown(player.dispose);
      try {
        expect(await source.hasPermission(), isTrue);
        final pcm = await source.start(sampleRate: sampleRate, channels: 1);
        var peakPower = 0.0;
        var chunks = 0;
        final recording = pcm.listen((bytes) {
          chunks++;
          peakPower = math.max(
            peakPower,
            detector.powerInt16(Pcm.int16FromBytes(bytes)),
          );
        });
        addTearDown(recording.cancel);
        await Future<void>.delayed(const Duration(seconds: 1));
        expect(chunks, greaterThan(0));
        final roomPower = peakPower;
        peakPower = 0;
        final samples = Float64List(sampleRate * length.inSeconds);
        for (var i = 0; i < samples.length; i++) {
          samples[i] = 0.25 * math.sin(2 * math.pi * toneHz * i / sampleRate);
        }
        await player.play(
          WorkbenchController.monoWav(samples, sampleRate),
          length: length,
        );
        expect(player.isPlaying, isTrue);
        await Future<void>.delayed(length);
        final playingPower = peakPower;
        await Future<void>.delayed(const Duration(milliseconds: 500));
        expect(player.isPlaying, isFalse);
        peakPower = 0;
        await Future<void>.delayed(const Duration(seconds: 1));
        final stoppedPower = peakPower;
        expect(
          playingPower,
          greaterThan(math.max(roomPower, stoppedPower) * 10 + 1e-10),
          reason:
              '731 Hz power before=$roomPower, during=$playingPower, '
              'after=$stoppedPower',
        );
        debugPrint(
          'MEDIA_AUDIO_EVIDENCE 731Hz '
          'before=$roomPower during=$playingPower after=$stoppedPower',
        );
      } finally {
        try {
          await source.stop();
        } finally {
          await source.dispose();
        }
      }
    },
    skip: !_enabled,
  );
}

/// Observe the native reply without replacing scanner platform behavior.
int Function() _observeCameraStops(WidgetTester tester) {
  const channel = 'dev.steenbakker.mobile_scanner/scanner/method';
  const codec = StandardMethodCodec();
  final messenger = tester.binding.defaultBinaryMessenger;
  var stops = 0;
  messenger.setMockMessageHandler(channel, (message) async {
    final reply = await messenger.delegate.send(channel, message);
    if (message != null &&
        reply != null &&
        codec.decodeMethodCall(message).method == 'stop') {
      try {
        codec.decodeEnvelope(reply);
        stops++;
      } on PlatformException {
        // Forward the native error to the caller and record no release.
      }
    }
    return reply;
  });
  addTearDown(() => messenger.setMockMessageHandler(channel, null));
  return () => stops;
}

void _testSelectedRoute() {
  testWidgets('the selected route plays, captures and returns to playback', (
    tester,
  ) async {
    const rate = 48000;
    const length = Duration(seconds: 6);
    final player = SoloudClipPlayer();
    final samples = Float64List(rate);
    for (var i = 0; i < samples.length; i++) {
      if (i < rate ~/ 3) {
        samples[i] = 0.05 * math.sin(2 * math.pi * 731 * i / rate);
      }
    }
    final wav = WorkbenchController.monoWav(samples, rate);

    Future<void> play(String stage) async {
      bool? heardOnExpectedOutput;
      try {
        await player.play(wav, length: length, loop: true);
        expect(player.isPlaying, isTrue);
        debugPrint('MEDIA_ROUTE_EVIDENCE playback=$stage');
        await _audioPrompt(
          tester,
          'Listen for repeated beeps on the selected output ($stage).',
          onAnswer: (heard) => heardOnExpectedOutput ??= heard,
        );
        await _waitFor(
          tester,
          () => heardOnExpectedOutput != null,
          timeout: const Duration(minutes: 1),
          reason: 'Confirm which output actually played the beeps.',
        );
        expect(heardOnExpectedOutput, isTrue, reason: 'Playback $stage');
        debugPrint('MEDIA_ROUTE_EVIDENCE operatorHeard=$stage');
      } finally {
        await player.stop();
      }
      expect(player.isPlaying, isFalse);
    }

    final source = RecordPcmSource();
    addTearDown(player.dispose);
    addTearDown(source.dispose);
    await play('initial');
    expect(await source.hasPermission(), isTrue);
    await _audioPrompt(
      tester,
      'Keep quiet while the input baseline is measured.',
    );
    final pcm = await source.start(sampleRate: rate, channels: 1);
    var bytes = 0;
    var peakPower = 0.0;
    final capture = pcm.listen((chunk) {
      bytes += chunk.length;
      peakPower = math.max(peakPower, _pcmSignalPower(chunk));
    });
    try {
      debugPrint('MEDIA_ROUTE_EVIDENCE capture=active');
      final sampleWindow = length ~/ 2;
      await Future<void>.delayed(sampleWindow);
      final firstBytes = bytes;
      expect(firstBytes, greaterThan(0));
      final roomPower = peakPower;
      peakPower = 0;
      await _audioPrompt(tester, 'Speak now into the selected microphone.');
      await Future<void>.delayed(sampleWindow);
      expect(bytes, greaterThan(firstBytes));
      debugPrint('MEDIA_ROUTE_EVIDENCE captureBytes=$bytes');
      expect(
        peakPower,
        greaterThan(math.max(roomPower * 3, 1e-7)),
        reason: 'The input did not pick up speech above its room baseline.',
      );
      debugPrint(
        'MEDIA_ROUTE_EVIDENCE quietPower=$roomPower speechPower=$peakPower',
      );
    } finally {
      await capture.cancel();
      await source.stop();
    }
    await play('afterCapture');
  }, skip: !_enabled);
}

Future<void> _audioPrompt(
  WidgetTester tester,
  String message, {
  ValueChanged<bool>? onAnswer,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              if (onAnswer != null) ...[
                FilledButton(
                  onPressed: () => onAnswer(true),
                  child: const Text('Heard on the selected output'),
                ),
                OutlinedButton(
                  onPressed: () => onAnswer(false),
                  child: const Text('Missing or wrong output'),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// Mean square after removing DC, so silence or a frozen nonzero sample
/// cannot count as an input signal. The waveform is discarded after this.
double _pcmSignalPower(Uint8List bytes) {
  final samples = Pcm.int16FromBytes(bytes);
  if (samples.isEmpty) return 0;
  var sum = 0.0;
  var squares = 0.0;
  for (final sample in samples) {
    final normalized = sample * Pcm.int16Scale;
    sum += normalized;
    squares += normalized * normalized;
  }
  final mean = sum / samples.length;
  return math.max(0, squares / samples.length - mean * mean);
}

Future<void> _waitFor(
  WidgetTester tester,
  bool Function() ready, {
  Duration timeout = const Duration(seconds: 30),
  required String reason,
}) async {
  final elapsed = Stopwatch()..start();
  while (!ready() && elapsed.elapsed < timeout) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  expect(ready(), isTrue, reason: reason);
}
