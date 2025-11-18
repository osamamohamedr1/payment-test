import 'package:flutter/material.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/payment_item.dart';

class PaymentItemsListview extends StatefulWidget {
  const PaymentItemsListview({super.key});

  @override
  State<PaymentItemsListview> createState() => _PaymentItemsListviewState();
}

class _PaymentItemsListviewState extends State<PaymentItemsListview> {
  int selectedIndex = 0;
  final List<String> images = [
    'assets/svgs/card.svg',
    'assets/svgs/paypal.svg',
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        itemCount: images.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: PaymentItem(
                isSelected: selectedIndex == index,
                image: images[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
