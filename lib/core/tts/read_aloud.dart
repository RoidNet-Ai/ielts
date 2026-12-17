import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/strings.dart';

/// Read-aloud button for open questions, free and Pro alike. Uses the
/// device text-to-speech voice, so it works offline when the device has
/// the voice installed; there are no recorded audio files in the app.
///
/// Outcomes are kept apart, per owner rule:
/// - played: the device voice finished (or is speaking) this text.
/// - interrupted: a newer tap, stop or leaving the screen cut it off.
///   Never shown as an error.
/// - failed: the device voice could not speak at all. Only this shows
///   a simple message, and it never blames the internet.
class ReadAloudButton extends StatefulWidget {
  const ReadAloudButton({super.key, required this.text, this.language = 'en-US'});
  final String text;
  final String language;

  @override
  State<ReadAloudButton> createState() => _ReadAloudButtonState();
}

class _ReadAloudButtonState extends State<ReadAloudButton> {
  FlutterTts? _tts;
  bool _speaking = false;
  int _run = 0;

  void _log(String outcome) => debugPrint('TTS: $outcome');

  Future<void> _toggle() async {
    if (kIsWeb) return;
    final tts = _tts ??= FlutterTts();
    if (_speaking) {
      _run++;
      _log('interrupted');
      if (mounted) setState(() => _speaking = false);
      try {
        await tts.stop();
      } catch (_) {}
      return;
    }
    final run = ++_run;
    var settled = false;
    void finish(String outcome, {bool toast = false}) {
      if (settled || run != _run) return;
      settled = true;
      _log(outcome);
      if (!mounted) return;
      setState(() => _speaking = false);
      if (toast) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.tr('readAloudFailed'))),
        );
      }
    }

    tts.setCompletionHandler(() => finish('played'));
    tts.setCancelHandler(() {
      // A cancel from our own stop/newer tap is an interruption.
      if (run == _run && _speaking) finish('interrupted');
    });
    tts.setErrorHandler((_) => finish('failed', toast: true));
    if (mounted) setState(() => _speaking = true);
    try {
      await tts.setLanguage(widget.language);
      await tts.setSpeechRate(0.45);
      await tts.awaitSpeakCompletion(true);
      final result = await tts.speak(widget.text);
      if (run != _run) return; // superseded: already logged interrupted
      if (result == 0) {
        finish('failed', toast: true);
      } else if (!settled) {
        // speak() resolved after completion on most engines; if the
        // completion handler has not fired, the voice did play.
        finish('played');
      }
    } catch (_) {
      if (run == _run) finish('failed', toast: true);
    }
  }

  @override
  void dispose() {
    if (_speaking) _log('interrupted');
    _run++;
    _tts?.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.tr('readAloud'),
      icon: Icon(_speaking
          ? Icons.stop_circle_outlined
          : Icons.volume_up_outlined),
      onPressed: _toggle,
    );
  }
}
