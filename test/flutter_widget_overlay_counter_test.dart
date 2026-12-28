import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widget_tree_depth_counter/widget_tree_depth_counter.dart';

void main() {
  testWidgets('Counts the nested counters', (tester) async {
    final depths = <int>[];
    await tester.pumpWidget(
      WidgetTreeDepthCounter(
        builder: (context, counter) {
          depths.add(counter);
          return WidgetTreeDepthCounter(
            builder: (context, counter) {
              depths.add(counter);
              return const SizedBox();
            },
          );
        },
      ),
    );

    expect(depths, [0, 1]);
  });

  testWidgets('count redefines the current value', (tester) async {
    final depths = <int>[];
    await tester.pumpWidget(
      WidgetTreeDepthCounter(
        count: 5,
        builder: (context, counter) => WidgetTreeDepthCounter(
          builder: (context, counter) {
            depths.add(counter);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(depths, [6]);
  });
}
