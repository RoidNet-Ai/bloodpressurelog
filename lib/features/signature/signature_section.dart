import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';

/// The seven-day gauge: home average plotted against the bands a clinician
/// uses, with the reading count. This screen exists only in this app.
class SignatureSection extends StatelessWidget {
  const SignatureSection({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final readings = state.displayEntries
        .where((entry) => entry.values['systolic'] is num)
        .take(28)
        .toList();
    final systolic = readings.isEmpty
        ? 0
        : (readings.fold<int>(
                    0, (sum, entry) => sum + (entry.values['systolic'] as num).toInt()) /
                readings.length)
            .round();
    final diastolic = readings.isEmpty
        ? 0
        : (readings.fold<int>(
                    0,
                    (sum, entry) =>
                        sum + ((entry.values['diastolic'] as num?)?.toInt() ?? 0)) /
                readings.length)
            .round();
    final scheme = Theme.of(context).colorScheme;
    final position = readings.isEmpty
        ? 0.0
        : ((systolic - 90) / 90).clamp(0.0, 1.0).toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lang == 'ar' ? 'متوسط القراءات' : 'Your average reading',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              readings.isEmpty ? '--' : '${lat(systolic)}/${lat(diastolic)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '${lat(readings.length)} ${lang == 'ar' ? 'قراءة' : 'readings'}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 45,
                          child: Container(height: 12, color: const Color(0xFFBFE3CB)),
                        ),
                        Expanded(
                          flex: 20,
                          child: Container(height: 12, color: const Color(0xFFFFE1A8)),
                        ),
                        Expanded(
                          flex: 35,
                          child: Container(height: 12, color: const Color(0xFFF5B7B1)),
                        ),
                      ],
                    ),
                    if (readings.isNotEmpty)
                      Positioned(
                        left: (width * position) - 7,
                        top: -4,
                        child: Container(
                          width: 14,
                          height: 20,
                          decoration: BoxDecoration(
                            color: scheme.onSurface,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('90', style: Theme.of(context).textTheme.bodySmall),
                    Text(
                      lang == 'ar' ? '135 (حد البيت)' : '135 (home limit)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text('180', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        Text(
          lang == 'ar'
              ? 'الحد المنزلي المعتاد 135 على 85. القياس في العيادة يختلف، فلا تقارن الاثنين مباشرة.'
              : 'The usual home threshold is 135 over 85. Clinic readings are different, so do not compare the two directly.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
