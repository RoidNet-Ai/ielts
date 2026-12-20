import 'package:flutter_test/flutter_test.dart';
import 'package:ielts/core/l10n/explanation_text.dart';

void main() {
  test('an English answer in an Arabic sentence is held in one isolate', () {
    const raw = 'الإجابة: present everywhere.';
    final out = isolateLatinRuns(raw);
    expect(out, 'الإجابة: \u2068present everywhere.\u2069');
    expect(out.indexOf('.') < out.indexOf('\u2069'), isTrue);
    expect('\u2068'.allMatches(out).length, 1);
    expect('\u2069'.allMatches(out).length, 1);
  });

  test('two runs get two isolates and the Arabic between them is untouched', () {
    final out = isolateLatinRuns('المصدر: OED و Cambridge.');
    expect('\u2068'.allMatches(out).length, 2);
    expect(out.contains('\u2068OED\u2069'), isTrue);
    expect(out.contains('\u2068Cambridge.\u2069'), isTrue);
    expect(out.contains(' و '), isTrue);
  });

  test('an Arabic-only explanation is returned unchanged', () {
    const raw = 'الإجابة: في كل مكان.';
    expect(isolateLatinRuns(raw), raw);
  });
}
