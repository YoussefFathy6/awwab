import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final EdgeInsets padding;
  const AppCard({super.key, required this.child, this.color, this.padding = const EdgeInsets.all(16)});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: child,
      );
}

class PageHeader extends StatelessWidget {
  final String title;
  const PageHeader(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
      );
}

class ChipsRow extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;
  const ChipsRow({super.key, required this.labels, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: Text(labels[i]),
                  selected: i == selected,
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(color: i == selected ? Colors.white : null),
                  onSelected: (_) => onSelected(i),
                ),
              ),
          ],
        ),
      );
}
