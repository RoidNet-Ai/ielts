import 'package:material_ui/material_ui.dart';

import '../../core/l10n/strings.dart';
import '../../core/widgets/language_journey_art.dart';

/// Overall IELTS band: average of the four section bands, rounded to the
/// nearest half band; .25 rounds up to .5 and .75 rounds up to the next
/// whole band (ielts.org, "IELTS scoring in detail").
double overallBand(double l, double r, double w, double s) {
  final avg = (l + r + w + s) / 4;
  return (avg * 2).roundToDouble() / 2;
}

class BandPage extends StatefulWidget {
  const BandPage({super.key});

  @override
  State<BandPage> createState() => _BandPageState();
}

class _BandPageState extends State<BandPage> {
  static final _values = [for (var i = 0; i <= 18; i++) i / 2];
  double _l = 6.5, _r = 6.5, _w = 6.0, _s = 6.5;

  Widget _picker(String label, double value, ValueChanged<double> on) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DropdownButtonFormField<double>(
        initialValue: value,
        decoration:
            InputDecoration(labelText: label, border: const OutlineInputBorder()),
        items: [
          for (final v in _values.reversed)
            DropdownMenuItem(value: v, child: Text(v.toStringAsFixed(1))),
        ],
        onChanged: (v) => setState(() => on(v ?? value)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final band = overallBand(_l, _r, _w, _s);
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('bandTitle'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(context.tr('bandSub'), style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          _picker(context.tr('bandListening'), _l, (v) => _l = v),
          _picker(context.tr('bandReading'), _r, (v) => _r = v),
          _picker(context.tr('bandWriting'), _w, (v) => _w = v),
          _picker(context.tr('bandSpeaking'), _s, (v) => _s = v),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  BandRings(
                    fraction: band / 9,
                    label: band.toStringAsFixed(1),
                    size: 150,
                  ),
                  const SizedBox(height: 8),
                  Text(band.toStringAsFixed(1),
                      style: theme.textTheme.displaySmall
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(context.tr('bandResult'),
                      style: theme.textTheme.labelMedium),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child:
                Text(context.tr('bandFooter'), style: theme.textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
