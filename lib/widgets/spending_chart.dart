import 'package:material_ui/material_ui.dart';

class SpendingChart extends StatelessWidget {
  const SpendingChart({
    required this.months,
    required this.values,
    required this.colors,
    required this.height,
    this.topLabel,
    super.key,
  });

  final List<String> months;
  final List<int> values;
  final List<Color> colors;
  final double height;
  final String? topLabel;

  @override
  Widget build(BuildContext context) {
    int maxValue = 1;
    for (final int value in values) {
      if (value > maxValue) {
        maxValue = value;
      }
    }

    final List<Widget> bars = <Widget>[];
    for (int i = 0; i < months.length; i++) {
      final double barHeight = height * values[i] / maxValue;
      final bool isLast = i == months.length - 1;

      bars.add(
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                if (topLabel != null && isLast)
                  Text(
                    topLabel!,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E2F),
                    ),
                  ),
                const SizedBox(height: 2),
                Container(
                  height: barHeight,
                  decoration: BoxDecoration(
                    color: colors[i],
                    border: Border.all(color: Colors.black, width: 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 4),
                Text(months[i], style: const TextStyle(fontSize: 10)),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: SizedBox(
        height: height + 50,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: bars,
        ),
      ),
    );
  }
}
