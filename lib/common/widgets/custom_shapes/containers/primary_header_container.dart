import 'package:ecommerce/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce/common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class PrimaryHeaderContainer extends StatelessWidget {
  const PrimaryHeaderContainer({
    super.key, required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CurveEdgeWidget(
      child: Container(
        color: CustomColors.primary,
        padding: EdgeInsets.only(bottom: 0),
        child: Stack(
          children: [
            Positioned(
              right: -250,
              top: -150,
              child: CircularContainer(
                backgroundColor: CustomColors.textWhite.withValues(alpha: 0.1)
              ),
            ),
            Positioned(
              right: -300,
              top: 100,
              child: CircularContainer(
                backgroundColor: CustomColors.textWhite.withValues(alpha: 0.1)
              ),
            ),
            child
          ],
        ),
      ),
    );
  }
}
