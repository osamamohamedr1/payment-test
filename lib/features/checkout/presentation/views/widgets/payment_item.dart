import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PaymentItem extends StatelessWidget {
  const PaymentItem({super.key, required this.isSelected, required this.image});
  final bool isSelected;
  final String image;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      width: 105,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isSelected
              ? Color(0xff34A853)
              : Colors.black.withValues(alpha: .5),
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isSelected ? Color(0xff34A853) : Colors.transparent,
            spreadRadius: 0,
            blurRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Center(
        child: SvgPicture.asset(image, height: 27, fit: BoxFit.scaleDown),
      ),
    );
  }
}
