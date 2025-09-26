import 'package:flutter/material.dart';

class ProgressChart extends StatelessWidget {
  final int inProgressCount;
  final int completedCount;

  const ProgressChart({
    super.key,
    required this.inProgressCount,
    required this.completedCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = inProgressCount + completedCount;
    
    if (total == 0) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.trending_up,
                size: 48,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 8),
              Text(
                'No progress data yet',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      height: 200,
      child: Row(
        children: [
          // Chart visualization
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomPaint(
                painter: ProgressChartPainter(
                  inProgressCount: inProgressCount,
                  completedCount: completedCount,
                  primaryColor: Theme.of(context).colorScheme.primary,
                  secondaryColor: Colors.green,
                ),
                child: Container(),
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Legend
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLegendItem(
                  context,
                  'Completed',
                  completedCount,
                  Colors.green,
                  Icons.check_circle,
                ),
                const SizedBox(height: 12),
                _buildLegendItem(
                  context,
                  'In Progress',
                  inProgressCount,
                  Theme.of(context).colorScheme.primary,
                  Icons.play_circle,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total: $total',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Completion Rate: ${total > 0 ? ((completedCount / total) * 100).toInt() : 0}%',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(
    BuildContext context,
    String label,
    int count,
    Color color,
    IconData icon,
  ) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          icon,
          size: 16,
          color: color,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$count roadmaps',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProgressChartPainter extends CustomPainter {
  final int inProgressCount;
  final int completedCount;
  final Color primaryColor;
  final Color secondaryColor;

  ProgressChartPainter({
    required this.inProgressCount,
    required this.completedCount,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final total = inProgressCount + completedCount;
    if (total == 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width < size.height ? size.width : size.height) / 2 - 20;

    // Draw completed section
    if (completedCount > 0) {
      final completedSweepAngle = (completedCount / total) * 2 * 3.14159;
      final completedPaint = Paint()
        ..color = secondaryColor
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.14159 / 2, // Start from top
        completedSweepAngle,
        true,
        completedPaint,
      );
    }

    // Draw in progress section
    if (inProgressCount > 0) {
      final inProgressSweepAngle = (inProgressCount / total) * 2 * 3.14159;
      final inProgressPaint = Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.14159 / 2 + (completedCount / total) * 2 * 3.14159,
        inProgressSweepAngle,
        true,
        inProgressPaint,
      );
    }

    // Draw inner circle
    final innerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.6, innerPaint);

    // Draw center text
    final textPainter = TextPainter(
      text: TextSpan(
        text: '$total',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is ProgressChartPainter &&
        (oldDelegate.inProgressCount != inProgressCount ||
            oldDelegate.completedCount != completedCount);
  }
}



