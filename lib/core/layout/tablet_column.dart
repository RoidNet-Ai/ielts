import 'package:material_ui/material_ui.dart';

/// The width the app's content is designed for.
///
/// A phone is 390 dp wide and every screen is laid out for that. On an iPad the
/// same screens get 1024 dp, and without a limit each row, card and paragraph
/// stretches across the whole width - the answer cards on the quiz screen ended
/// a third of the way down a screen that was otherwise empty. The layout was not
/// "wider with more air", it was stretched.
///
/// So above [maxWidth] the app draws the column it draws on a phone, centred,
/// and the extra width becomes margin. Nothing about the phone layout changes:
/// 390 dp is under the limit, so the column is the full width there.
class TabletColumn extends StatelessWidget {
  const TabletColumn({super.key, required this.child, this.maxWidth = 700});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= maxWidth) return child;
        return ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
