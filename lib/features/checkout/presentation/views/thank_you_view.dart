import 'package:flutter/material.dart';
import 'package:payment_test/features/checkout/presentation/views/widgets/thank_you_body.dart';

class ThankYouView extends StatelessWidget {
  const ThankYouView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black, size: 30),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ThankYouBody(),

            Positioned(
              left: -20,
              bottom: MediaQuery.of(context).size.height * 0.2,
              child: CircleAvatar(backgroundColor: Colors.white),
            ),
            Positioned(
              right: -20,
              bottom: MediaQuery.of(context).size.height * 0.2,
              child: CircleAvatar(backgroundColor: Colors.white),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height * 0.2 + 20,
              right: 25,
              left: 25,

              child: Row(
                children: List.generate(20, (index) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 3),
                      color: Color(0xffB8B8B8),
                      height: 1,
                    ),
                  );
                }),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: -50,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xffD9D9D9),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xff34A853),
                  child: Icon(Icons.check, size: 60, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
