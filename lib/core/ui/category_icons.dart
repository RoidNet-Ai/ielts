import 'package:material_ui/material_ui.dart';

/// The glyph a category's own icon name draws. The name comes from the app's
/// content file, so a category added there picks a picture here instead of
/// every card sharing one stock glyph.
///
/// A name with no arm draws [Icons.category]: a new category must still draw
/// something rather than crash, and the test beside this file fails when the
/// content names a glyph that is missing.
IconData categoryIcon(String name) => switch (name) {
      'translate' => Icons.translate,
      'menu_book' => Icons.menu_book,
      'edit_note' => Icons.edit_note,
      'hearing' => Icons.hearing,
      'rate_review' => Icons.rate_review,
      'record_voice_over' => Icons.record_voice_over,
  _ => Icons.category,
};
