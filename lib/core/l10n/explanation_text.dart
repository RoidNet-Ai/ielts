import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/question.dart';

/// Translated explanations by question id, per language. English is the
/// source text stored in the question itself; assets/questions/i18n/ LANG .json
/// carries the translations (this app's differentiator: Arabic explanations).
final explanationsProvider =
    FutureProvider.family<Map<String, String>, String>((ref, lang) async {
  if (lang == 'en') return const {};
  try {
    final raw = await rootBundle.loadString('assets/questions/i18n/$lang.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.map((k, v) => MapEntry(k, v as String));
  } catch (_) {
    return const {};
  }
});


/// Wraps every maximal run of Latin text in a first-strong isolate (U+2068) …
/// (U+2069). In an Arabic paragraph the English answer is a left-to-right run
/// inside a right-to-left one, and the full stop at its end is a neutral: it
/// takes the paragraph's direction and lands at the left end of the run, so the
/// frame reads ".present everywhere". An isolate holds the order for a run of
/// any length, which a single LRM does not.
String isolateLatinRuns(String text) {
  final latin = RegExp(r'[A-Za-z][\x20-\x7E]*');
  return text.replaceAllMapped(latin, (m) {
    final run = m[0]!;
    final body = run.replaceFirst(RegExp(r'\s+$'), '');
    // trailing spaces stay outside the isolate, so the words keep their spacing
    return '\u2068$body\u2069${run.substring(body.length)}';
  });
}

/// The explanation in the app language when a translation exists, else English.
class ExplanationText extends ConsumerWidget {
  const ExplanationText(this.question, {super.key, this.style});
  final Question question;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = Localizations.localeOf(context).languageCode;
    final map = ref.watch(explanationsProvider(lang)).value ?? const {};
    final raw = map[question.id] ?? question.explanation;
    return Text(lang == 'ar' ? isolateLatinRuns(raw) : raw, style: style);
  }
}
