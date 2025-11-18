import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:payment_test/core/widgets/custom_app_bar.dart';
import 'package:payment_test/features/checkout/presentation/views/thank_you_view.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/custom_button.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/custom_credit_card.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/payment_items_list_view.dart';

class PaymentDetailsView extends StatefulWidget {
  const PaymentDetailsView({super.key});

  @override
  State<PaymentDetailsView> createState() => _PaymentDetailsViewState();
}

class _PaymentDetailsViewState extends State<PaymentDetailsView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Payment Details'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  PaymentItemsListview(),
                  CustomCreditCard(
                    formKey: formKey,
                    autovalidateMode: autovalidateMode,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              text: 'Pay Now',
              onTap: () {
                if (formKey.currentState?.validate() ?? false) {
                  log('Valid Card');
                } else {
                  setState(() {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ThankYouView(),
                      ),
                    );
                    autovalidateMode = AutovalidateMode.always;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
