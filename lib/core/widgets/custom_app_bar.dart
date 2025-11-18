import 'package:flutter/material.dart';
import 'package:payment_test/core/utils/text_styles.dart';

AppBar buildAppBar(final String title) {
  return AppBar(
    centerTitle: true,

    leading: Icon(Icons.arrow_back_rounded, size: 28),
    title: Text(title, style: TextStyles.style25),
  );
}
