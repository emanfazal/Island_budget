import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryPieChart extends StatelessWidget {
  final List<double> values;
  final List<Color> colors;
  final double radius;
  final double donutHoleRadius;
  final Color donutHoleColor;

  const CategoryPieChart({
    required this.values,
    required this.colors,
    super.key,
    this.radius = 28.0,
    this.donutHoleRadius = 45.0,
    this.donutHoleColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150.w,
      height: 160.h,
      child: PieChart(
        PieChartData(
          sections: _buildSections(),
          centerSpaceRadius: donutHoleRadius.r,
          sectionsSpace: 0,
          startDegreeOffset: -90,
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    return List.generate(values.length, (index) {
      final value = values[index];

      return PieChartSectionData(
        value: value,
        color: colors[index % colors.length],
        radius: radius.r,
        showTitle: false,
      );
    });
  }
}
