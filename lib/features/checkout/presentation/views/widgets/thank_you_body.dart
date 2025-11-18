import 'package:flutter/material.dart';
import 'package:payment_test/core/utils/text_styles.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/card_info_widget.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/payment_barcode.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/total_price_widget.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/transaction_info_item.dart';

class ThankYouBody extends StatelessWidget {
  const ThankYouBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffD9D9D9),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            SizedBox(height: 60),
            Text('Thank you!', style: TextStyles.style25),
            SizedBox(height: 2),
            Text('Your transaction was successful', style: TextStyles.style20),
            SizedBox(height: 40),
            TransactionInfoItem(label: 'Date', value: '01/24/2023'),
            SizedBox(height: 20),
            TransactionInfoItem(label: 'Time', value: '10:15 AM'),
            SizedBox(height: 20),
            TransactionInfoItem(label: 'To', value: 'Sam Louis'),
            SizedBox(height: 30),
            Divider(color: Colors.grey.shade400, thickness: 1),
            SizedBox(height: 20),
            TotalPrice(title: 'Total', value: '\$50.97'),
            SizedBox(height: 30),
            CardInfoWidget(),
            Spacer(),
            PaymentBarcode(),
            SizedBox(
              height:
                  ((MediaQuery.of(context).size.height * 0.2 + 20) / 2) - 42,
            ),
          ],
        ),
      ),
    );
  }
}
