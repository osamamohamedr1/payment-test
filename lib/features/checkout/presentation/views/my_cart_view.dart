import 'package:flutter/material.dart';
import 'package:payment_test/core/widgets/custom_app_bar.dart';
import 'package:payment_test/features/checkout/presentation/views/payment_details_view.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/cart_order_info.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/custom_button.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/payment_items_list_view.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/total_price_widget.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('My Cart'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 18),
            Expanded(child: Image.asset('assets/images/cart.png')),
            const SizedBox(height: 25),
            const OrderInfoItem(title: 'Order Subtotal', value: r'42.97$'),
            const SizedBox(height: 3),
            const OrderInfoItem(title: 'Discount', value: r'0$'),
            const SizedBox(height: 3),
            const OrderInfoItem(title: 'Shipping', value: r'8$'),
            const Divider(thickness: 2, height: 34, color: Color(0xffC7C7C7)),
            const TotalPrice(title: 'Total', value: r'$50.97'),
            const SizedBox(height: 16),
            CustomButton(
              text: 'Complete Payment',
              onTap: () {
                // Navigator.of(context).push(
                //   MaterialPageRoute(
                //     builder: (context) => const PaymentDetailsView(),
                //   ),
                // );

                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (context) {
                    return PaymentMethodsSheet();
                  },
                );
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class PaymentMethodsSheet extends StatelessWidget {
  const PaymentMethodsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          PaymentItemsListview(),
          SizedBox(height: 20),
          CustomButton(
            text: 'Proceed to Pay',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const PaymentDetailsView(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
