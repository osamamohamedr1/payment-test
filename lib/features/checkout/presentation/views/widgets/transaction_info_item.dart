import 'package:flutter/material.dart';
import 'package:payment_test/core/utils/text_styles.dart';

class TransactionInfoItem extends StatelessWidget {
  const TransactionInfoItem({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyles.style18),
        Text(value, style: TextStyles.styleBold18),
      ],
    );
  }
}
