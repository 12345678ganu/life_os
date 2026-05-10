import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/wellbeing_provider.dart';
import '../../widgets/common_widgets.dart';

class WellbeingScreen extends ConsumerWidget {
  const WellbeingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wellbeing = ref.watch(wellbeingProvider);
    final wellbeingNotifier = ref.read(wellbeingProvider.notifier);
    final yearsLostToday = wellbeing.getYearsLostToday();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Digital Wellbeing',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Life Drain Warning
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.red[400]!,
                    Colors.red[600]!,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '⚠️ Life Drain Calculator',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Years lost to screen time today:',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    yearsLostToday.toStringAsFixed(4),
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 42,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Based on ${wellbeing.dailyScreenTime.toStringAsFixed(1)}h screen time',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Screen Time Input
            Text(
              'Update Daily Screen Time',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: TextEditingController(
                        text: wellbeing.dailyScreenTime.toString(),
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Hours',
                        border: InputBorder.none,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty) {
                          wellbeingNotifier.updateDailyScreenTime(
                            double.tryParse(value) ?? 0,
                          );
                        }
                      },
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showScreenTimeDialog(
                      context,
                      wellbeingNotifier,
                      wellbeing,
                    ),
                    child: const Text('Edit'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Stats
            Text(
              'Statistics',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: StatCardWidget(
                    title: 'Today',
                    value: '${wellbeing.dailyScreenTime.toStringAsFixed(1)}h',
                    backgroundColor: const Color(0xFFEF8F5A),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCardWidget(
                    title: 'Life Expectancy',
                    value: '${wellbeing.lifeExpectancy.toStringAsFixed(0)}y',
                    backgroundColor: const Color(0xFF4CAF50),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Tips
            Container(
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue[200]!),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 Tips to Reduce Screen Time',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    'Take a 20-20-20 break (every 20 min, look 20 feet away for 20 sec)',
                    'Use focus mode during work hours',
                    'Turn off non-essential notifications',
                    'Set screen time limits before bed',
                    'Practice mindfulness and meditation',
                  ]
                      .map((tip) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('✓ ', style: GoogleFonts.dmSans(fontSize: 12)),
                                Expanded(
                                  child: Text(
                                    tip,
                                    style: GoogleFonts.dmSans(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showScreenTimeDialog(
    BuildContext context,
    WellbeingNotifier wellbeingNotifier,
    WellbeingData wellbeing,
  ) {
    final screenTimeController = TextEditingController(
      text: wellbeing.dailyScreenTime.toString(),
    );
    final lifeExpectancyController = TextEditingController(
      text: wellbeing.lifeExpectancy.toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Update Wellbeing Settings',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: screenTimeController,
              decoration: InputDecoration(
                labelText: 'Daily Screen Time (hours)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: lifeExpectancyController,
              decoration: InputDecoration(
                labelText: 'Life Expectancy (years)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
            ),
          ),
          FilledButton(
            onPressed: () {
              wellbeingNotifier.updateDailyScreenTime(
                double.tryParse(screenTimeController.text) ?? 0,
              );
              wellbeingNotifier.setLifeExpectancy(
                double.tryParse(lifeExpectancyController.text) ?? 75,
              );
              Navigator.pop(context);
            },
            child: Text(
              'Save',
              style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
