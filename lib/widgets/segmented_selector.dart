import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Clean segmented selector with sliding indicator pill.
class SegmentedSelector<T> extends StatelessWidget {
  final List<T> options;
  final T selectedOption;
  final String Function(T) labelBuilder;
  final ValueChanged<T> onSelected;
  final Color? activeColor;

  const SegmentedSelector({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.labelBuilder,
    required this.onSelected,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = activeColor ?? AppColors.brand;
    final selectedIndex = options.indexOf(selectedOption);

    return LayoutBuilder(
      builder: (context, constraints) {
        final segW = constraints.maxWidth / options.length;

        return Container(
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                left: selectedIndex * segW + 3,
                top: 3,
                bottom: 3,
                width: segW - 6,
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: options.map((option) {
                  final isSelected = option == selectedOption;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onSelected(option),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.inkOnBrand
                                : AppColors.inkSecondary,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            fontSize: 13,
                          ),
                          child: Text(labelBuilder(option)),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
