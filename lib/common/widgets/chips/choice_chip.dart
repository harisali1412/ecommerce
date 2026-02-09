import 'package:ecommerce/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class CustomChoiceChip extends StatelessWidget {
  const CustomChoiceChip({
    super.key, 
    required this.text, 
    required this.selected, 
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = HelperFunction.getColor(text) != null;

    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.tealAccent),
      child: ChoiceChip(
        label: isColor ? SizedBox() : Text(text), 
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? CustomColors.white : null),
        avatar: isColor ? CircularContainer(
          height: 50, width: 50, backgroundColor: HelperFunction.getColor(text)!,) : null,
        labelPadding: isColor ? EdgeInsets.all(0) : null,
        padding: isColor ? EdgeInsets.all(0) : null,
        shape: isColor ? CircleBorder() : null,
        backgroundColor: isColor ? HelperFunction.getColor(text)! : null,
      ),
    );
  }
}