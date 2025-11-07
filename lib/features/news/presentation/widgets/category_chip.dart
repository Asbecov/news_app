import 'package:flutter/material.dart';

typedef OnSelectedChipCallBack<T> = void Function(T);

class CategoryChip<T> extends StatelessWidget {
  final String label;
  final bool isSelected;
  final OnSelectedChipCallBack<T> onTap;

  const CategoryChip({
    required super.key,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  }) : assert(key is ValueKey<T>);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 17,
          color: Colors.white,
          fontWeight: FontWeight.w400,
        ),
      ),
      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      side: BorderSide.none,
      selected: isSelected,
      selectedColor: const Color(0xFF2F78FF),
      backgroundColor: const Color(0xFFC1C1C1),
      onSelected: (_) => onTap((key as ValueKey<T>).value),
    ),
  );
}
